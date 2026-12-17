package com.fluttercandies.photo_manager_native_image

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class HdrAssetViewTest {
    @Test
    fun decodedCacheSeparatesRevisionsForSameAssetId() {
        val cache = HdrRevisionCache<String>()
        cache.putDecoded("42", 100L, "hdr-v1")

        assertEquals("hdr-v1", cache.getDecoded("42", 100L))
        assertNull(cache.getDecoded("42", 200L))

        cache.putDecoded("42", 200L, "hdr-v2")
        assertEquals("hdr-v2", cache.getDecoded("42", 200L))
    }

    @Test
    fun sdrNegativeCacheSeparatesRevisionsForSameAssetId() {
        val cache = HdrRevisionCache<String>()
        cache.markSdr("42", 100L)

        assertTrue(cache.isSdr("42", 100L))
        assertFalse(cache.isSdr("42", 200L))
    }
}
