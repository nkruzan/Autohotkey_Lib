;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

class System extends Object {
	#Include System.Constants.ahk
	static Get(Key) => SysGet(System.Constants[Key])

	static GenerateUUID(braces := false, uppercase := false) {
	    guid := Buffer(16)
		if DllCall("ole32\CoCreateGuid", "Ptr", guid) != 0
			throw Error("Failed to generate UUID.")

		; StringFromGUID2 writes 38 characters + 1 null terminator (UTF-16)
		strBuf := Buffer(39 * 2)
		DllCall("ole32\StringFromGUID2", "Ptr", guid, "Ptr", strBuf, "Int", 39)

		uuid := StrGet(strBuf, "UTF-16")
		if !braces
			uuid := Trim(uuid, "{}")
		return uppercase ? StrUpper(uuid) : StrLower(uuid)
	}
	class Hash extends Object {
		class MD5 {
			class _ {
				static ContextToHex(ctx, uppercase := false){
					; Digest is stored at byte offset 88 (16 bytes long) in the MD5_CTX struct
					; Flag 0x4000000C = CRYPT_STRING_HEXRAW (0xC) | CRYPT_STRING_NOCRLF (0x40000000)
					hexLen := 33
					VarSetStrCapacity(&hex, hexLen)
					DllCall("crypt32\CryptBinaryToString",
						"Ptr", ctx.Ptr + 88,
						"UInt", 16,
						"UInt", 0x4000000C,
						"Str", hex,
						"UInt*", &hexLen)
					return uppercase ? StrUpper(hex) : hex
				}
			}
			__New(str?){
				if (IsSet(str))
					return System.Hash.MD5.String(str)
			}

			static String(str, uppercase := false) {
				; Convert UTF-16 string to UTF-8 bytes (excluding null terminator)
				byteLen := StrPut(str, "UTF-8") - 1
				buf := Buffer(byteLen)
				StrPut(str, buf, "UTF-8")
				return System.Hash.MD5.Buffer(buf, uppercase)
			}
			static Buffer(buf, uppercase := false) {
				ctx := Buffer(104, 0)
				DllCall("advapi32\MD5Init", "Ptr", ctx)
				DllCall("advapi32\MD5Update", "Ptr", ctx, "Ptr", buf, "UInt", buf.Size)
				DllCall("advapi32\MD5Final", "Ptr", ctx)
				return System.Hash.MD5._.ContextToHex(ctx, uppercase)
			}
			static File(filePath, uppercase := false, chunkSize := 65536) {
				if !FileExist(filePath)
					throw Error("File not found: " filePath)

				file := FileOpen(filePath, "r")
				ctx := Buffer(104, 0)
				buf := Buffer(chunkSize)

				DllCall("advapi32\MD5Init", "Ptr", ctx)
				while (bytesRead := file.RawRead(buf)) > 0 {
					DllCall("advapi32\MD5Update", "Ptr", ctx, "Ptr", buf, "UInt", bytesRead)
				}
				file.Close()
				DllCall("advapi32\MD5Final", "Ptr", ctx)

				return System.Hash.MD5._.ContextToHex(ctx, uppercase)
			}

		}
	}
	class User {
		static Encrypt(str){
				; Convert string to UTF-8 buffer
				size := StrPut(str, "UTF-8")
				inBuf := Buffer(size)
				StrPut(str, inBuf, "UTF-8")

				; DATA_BLOB struct: cbData (UPtr on x64 alignment) + pbData (Ptr)
				inBlob := Buffer(A_PtrSize * 2, 0)
				NumPut("UInt", size, inBlob, 0)
				NumPut("Ptr", inBuf.Ptr, inBlob, A_PtrSize)

				outBlob := Buffer(A_PtrSize * 2, 0)

				if !DllCall("Crypt32\CryptProtectData", "Ptr", inBlob, "Ptr", 0, "Ptr", 0, "Ptr", 0, "Ptr", 0, "UInt", 0, "Ptr", outBlob)
					throw OSError()

				outSize := NumGet(outBlob, 0, "UInt")
				outPtr := NumGet(outBlob, A_PtrSize, "Ptr")

				; Encode binary output to Base64 string for easy storage
				b64Len := 0
				DllCall("Crypt32\CryptBinaryToStringW", "Ptr", outPtr, "UInt", outSize, "UInt", 0x40000001, "Ptr", 0, "UInt*", &b64Len) ; CRYPT_STRING_BASE64 | CRYPT_STRING_NOCRLF
				b64Buf := Buffer(b64Len * 2)
				DllCall("Crypt32\CryptBinaryToStringW", "Ptr", outPtr, "UInt", outSize, "UInt", 0x40000001, "Ptr", b64Buf, "UInt*", &b64Len)

				DllCall("Kernel32\LocalFree", "Ptr", outPtr)
				return StrGet(b64Buf, "UTF-16")
			}
		static Decrypt(b64Str){
			; Decode Base64 string back to binary
			binLen := 0
			if !DllCall("Crypt32\CryptStringToBinaryW", "Str", b64Str, "UInt", 0, "UInt", 0x1, "Ptr", 0, "UInt*", &binLen, "Ptr", 0, "Ptr", 0) ; CRYPT_STRING_BASE64
				throw OSError()

			binBuf := Buffer(binLen)
			DllCall("Crypt32\CryptStringToBinaryW", "Str", b64Str, "UInt", 0, "UInt", 0x1, "Ptr", binBuf, "UInt*", &binLen, "Ptr", 0, "Ptr", 0)

			inBlob := Buffer(A_PtrSize * 2, 0)
			NumPut("UInt", binLen, inBlob, 0)
			NumPut("Ptr", binBuf.Ptr, inBlob, A_PtrSize)

			outBlob := Buffer(A_PtrSize * 2, 0)

			if !DllCall("Crypt32\CryptUnprotectData", "Ptr", inBlob, "Ptr", 0, "Ptr", 0, "Ptr", 0, "Ptr", 0, "UInt", 0, "Ptr", outBlob)
				throw OSError()

			outSize := NumGet(outBlob, 0, "UInt")
			outPtr := NumGet(outBlob, A_PtrSize, "Ptr")

			result := StrGet(outPtr, outSize, "UTF-8")
			DllCall("Kernel32\LocalFree", "Ptr", outPtr)
			return result
		}
	}
}