package com.novastore.nova_store

import java.io.File
import java.security.MessageDigest
import java.security.cert.X509Certificate
import java.util.jar.JarEntry
import java.util.jar.JarFile

/**
 * Cryptographically verifies signed F-Droid `index-v1.jar` archives using
 * Java's [JarFile] verification engine and checks the X.509 signing certificate's
 * SHA-256 fingerprint against an optional pinned value.
 */
object JarSignatureVerifier {
    fun verify(jarPath: String, expectedFingerprint: String?): Map<String, Any?> {
        val file = File(jarPath)
        if (!file.exists()) {
            return mapOf(
                "verified" to false,
                "error" to "JAR file not found: $jarPath",
            )
        }

        return try {
            JarFile(file, true).use { jar ->
                val indexEntry: JarEntry = jar.getJarEntry("index-v1.json")
                    ?: return mapOf(
                        "verified" to false,
                        "error" to "Archive missing index-v1.json",
                    )

                // Must fully drain the entry stream so JarFile populates certificates
                // and validates the cryptographic digest against the JAR signature.
                val buffer = ByteArray(16 * 1024)
                jar.getInputStream(indexEntry).use { stream ->
                    while (stream.read(buffer) != -1) {
                        // Drain stream to trigger verification.
                    }
                }

                val certs = indexEntry.certificates
                if (certs.isNullOrEmpty()) {
                    return mapOf(
                        "verified" to false,
                        "error" to "index-v1.json is not cryptographically signed",
                    )
                }

                val x509 = certs.firstOrNull { it is X509Certificate } as? X509Certificate
                    ?: return mapOf(
                        "verified" to false,
                        "error" to "No X.509 signing certificate found",
                    )

                val digest = MessageDigest.getInstance("SHA-256").digest(x509.encoded)
                val fingerprint = digest.joinToString("") { "%02X".format(it) }

                val normalizedExpected = expectedFingerprint
                    ?.replace(Regex("[\\s:]"), "")
                    ?.uppercase()
                    ?.takeIf { it.isNotEmpty() }

                if (normalizedExpected != null && fingerprint != normalizedExpected) {
                    return mapOf(
                        "verified" to false,
                        "fingerprint" to fingerprint,
                        "subject" to x509.subjectX500Principal.name,
                        "issuer" to x509.issuerX500Principal.name,
                        "error" to "Signing certificate fingerprint mismatch!",
                    )
                }

                mapOf(
                    "verified" to true,
                    "fingerprint" to fingerprint,
                    "subject" to x509.subjectX500Principal.name,
                    "issuer" to x509.issuerX500Principal.name,
                )
            }
        } catch (e: SecurityException) {
            mapOf(
                "verified" to false,
                "error" to "JAR signature tampered or invalid: ${e.message}",
            )
        } catch (e: Exception) {
            mapOf(
                "verified" to false,
                "error" to (e.message ?: "Unknown signature verification error"),
            )
        }
    }
}
