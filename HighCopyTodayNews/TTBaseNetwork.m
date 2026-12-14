//
//  TTBaseNetwork.m
//  HighCopyTodayNews
//
//  Created by hack on 2017/8/1.
//  Copyright © 2017年 hack. All rights reserved.
//

#import "TTBaseNetwork.h"
#import "TTMockData.h"
#import <AFNetworking/AFNetworking.h>

@implementation TTBaseNetwork

static AFHTTPSessionManager *manager = nil;
+ (AFHTTPSessionManager *)sharedManager {

    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [AFHTTPSessionManager manager];
        manager.responseSerializer = [AFJSONResponseSerializer  serializer];
        manager.requestSerializer.timeoutInterval = 10.0;
        manager.requestSerializer.stringEncoding = NSUTF8StringEncoding;
        manager.requestSerializer.cachePolicy = NSURLRequestReloadIgnoringLocalCacheData;
        manager.responseSerializer.acceptableContentTypes = [NSSet setWithObjects:@"application/json", @"text/plain", @"text/JavaScript", @"text/json", @"text/html", nil];


    });
    return manager;
}

/// Returns the real response when it is usable, otherwise the bundled sample data for this request
/// (the original API no longer returns data, see README).
+ (id)responseOrMock:(id)responseObject subURL:(NSString *)subURL parameters:(NSDictionary *)parameters {
    if ([TTMockData isUsableResponse:responseObject]) {
        return responseObject;
    }
    id mock = [TTMockData mockResponseForSubURL:subURL parameters:parameters];
    return mock ?: responseObject;
}

+ (void)getURL:(NSString *)subURL parameters:(NSDictionary *)parameters completionHandler:(void (^)(id responseObject))complete {

    NSString *url = [TTHostURL stringByAppendingPathComponent:subURL];
    NSString *mainUrl=[NSString stringWithFormat:@"%@/",url];
    if ([TTMockData isForced]) {
        id mock = [TTMockData mockResponseForSubURL:subURL parameters:parameters];
        if (mock) {
            if (complete) {
                complete(mock);
            }
            return;
        }
    }
    [[self sharedManager] GET:mainUrl parameters:parameters headers:nil progress:nil success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {

        if (complete) {
            complete([self responseOrMock:responseObject subURL:subURL parameters:parameters]);
        }

    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        if (complete) {
            complete([self responseOrMock:nil subURL:subURL parameters:parameters]);
        }
    }];
}


+ (void)postURL:(NSString *)subURL parameters:(NSDictionary *)parameters completionHandler:(void (^)(id responseObject))complete {

    NSString *url = [TTHostURL stringByAppendingPathComponent:subURL];
    NSString *mainUrl=[NSString stringWithFormat:@"%@/",url];
    if ([TTMockData isForced]) {
        id mock = [TTMockData mockResponseForSubURL:subURL parameters:parameters];
        if (mock) {
            if (complete) {
                complete(mock);
            }
            return;
        }
    }
    [[self sharedManager] POST:mainUrl parameters:parameters headers:nil progress:nil success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {

        if (complete) {
            complete([self responseOrMock:responseObject subURL:subURL parameters:parameters]);
        }

    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        if (complete) {
            complete([self responseOrMock:nil subURL:subURL parameters:parameters]);
        }
    }];
}


+ (id)resultData:(id)responseObject{
    NSDictionary *dic = responseObject;

    id obj = dic[@"data"];
    if ([obj isKindOfClass:[NSNull class]]) return nil;

    return obj;
}



+ (NSString *)resultMessage:(id)responseObject{
    NSDictionary *dic = nil;
    if (![responseObject isKindOfClass:[NSDictionary class]]) return @"";
    dic = responseObject;

    id obj = dic[@"message"];
    if (nil == obj) return @"";
    if (![obj isKindOfClass:[NSString class]]) return @"";

    return (NSString *)obj;
}

@end
