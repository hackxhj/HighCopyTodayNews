//
//  TTMockData.h
//  HighCopyTodayNews
//
//  The original server (lf.snssdk.com) no longer returns data for these requests, so the app falls
//  back to the sample JSON bundled in MockData/ whenever a request fails or comes back empty.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TTMockData : NSObject

/// YES when the app was launched with `-TTUseMockData YES` (Xcode scheme ▸ Arguments Passed On Launch).
/// All requests are then answered from the bundled sample data without touching the network.
+ (BOOL)isForced;

/// YES when `responseObject` looks like a real, usable server response.
+ (BOOL)isUsableResponse:(nullable id)responseObject;

/// Bundled sample response for the given request, or nil when there is none.
/// `subURL` is the path (possibly with a query string) passed to TTBaseNetwork.
+ (nullable id)mockResponseForSubURL:(NSString *)subURL parameters:(nullable NSDictionary *)parameters;

@end

NS_ASSUME_NONNULL_END
