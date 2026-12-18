import UIKit
import XCTest
@testable import photo_manager_native_image

final class HdrAssetViewTests: XCTestCase {
    override func tearDown() {
        HdrAssetView.resetCaches()
        super.tearDown()
    }

    func testTargetPixelSizeScalesShorterSideAndKeepsAspect() {
        XCTAssertEqual(HdrAssetView.targetPixelSize(width: 4032, height: 3024, shortSide: 2217),
                       CGSize(width: 2956, height: 2217))
    }

    func testTargetPixelSizeNeverExceedsTheOriginal() {
        XCTAssertEqual(HdrAssetView.targetPixelSize(width: 800, height: 600, shortSide: 2217),
                       CGSize(width: 800, height: 600))
    }

    func testDecodedCacheSeparatesRevisionsForSameAssetId() {
        let first = HdrDecodeResult(image: UIImage(), shortSide: 2217)
        HdrAssetView.storeDecoded(first, assetId: "asset-1", modified: 100)

        XCTAssertTrue(HdrAssetView.cachedDecoded(assetId: "asset-1", modified: 100) === first)
        XCTAssertNil(HdrAssetView.cachedDecoded(assetId: "asset-1", modified: 200))
    }

    func testSdrNegativeCacheSeparatesRevisionsForSameAssetId() {
        HdrAssetView.markSdr(assetId: "asset-1", modified: 100)

        XCTAssertTrue(HdrAssetView.isKnownSdr(assetId: "asset-1", modified: 100))
        XCTAssertFalse(HdrAssetView.isKnownSdr(assetId: "asset-1", modified: 200))
    }

    @available(iOS 17.0, *)
    func testFailedDecodeIsNotCachedAsSdr() {
        XCTAssertFalse(HdrAssetView.isHdr(nil, assetId: "asset-1", modified: 100))
        XCTAssertFalse(HdrAssetView.isKnownSdr(assetId: "asset-1", modified: 100))
    }

    @available(iOS 17.0, *)
    func testDecodedSdrImageIsCachedAsSdr() {
        XCTAssertFalse(HdrAssetView.isHdr(UIImage(), assetId: "asset-1", modified: 100))
        XCTAssertTrue(HdrAssetView.isKnownSdr(assetId: "asset-1", modified: 100))
    }
}
