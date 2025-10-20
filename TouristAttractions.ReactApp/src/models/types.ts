// Common base
export interface BaseEntity {
    id?: string;
    createdAt?: string;
}

// ---- USERS ----
export interface User extends BaseEntity {
    userId: string;
    firstName: string;
    lastName: string;
    email: string;
    createdAt: string;
    reviews?: Review[];
}

// ---- ATTRACTIONS ----
export interface Attraction extends BaseEntity {
    attractionId: string;
    attractionName: string;
    attractionDescription: string;
    attractionAddresses?: AttractionAddress;
    categories?: Category[];
    reviews?: Review[];
}

// ---- ATTRACTION ADDRESSES ----
export interface AttractionAddress {
    addressId: string;
    streetAddress: string;
    zipCode: string;
    cityPlace: string;
    country: string;
    attractions?: Attraction[];
}

// ---- CATEGORIES ----
export interface Category {
    categoryId: string;
    categoryName: string;
    attractions?: Attraction[];
}

// ---- REVIEWS ----
export interface Review {
    reviewId: string;
    reviewScore: number;
    reviewText: string;
    createdAt: string;
    users?: User;
    attractions?: Attraction;
}
