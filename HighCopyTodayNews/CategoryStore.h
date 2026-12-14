//
//  CategoryStore.h
//  HighCopyTodayNews
//
//  A tiny JSON-file cache for the channel (category) lists.
//  It replaces the WCDB database the project used originally: WCDB 1.0 no longer compiles with
//  current Xcode toolchains and it was only used to persist two small lists.
//

#import <Foundation/Foundation.h>

@class CategoryTitleModel;

NS_ASSUME_NONNULL_BEGIN

@interface CategoryStore : NSObject

/// A store that keeps its data in Application Support/ToDayDB/<name>.json
- (instancetype)initWithName:(NSString *)name;

/// Returns the cached categories (at most `limit` of them), or an empty array.
- (NSArray<CategoryTitleModel *> *)loadCategoriesWithLimit:(NSUInteger)limit;

/// Replaces the cached categories.
- (BOOL)saveCategories:(NSArray<CategoryTitleModel *> *)categories;

@end

NS_ASSUME_NONNULL_END
