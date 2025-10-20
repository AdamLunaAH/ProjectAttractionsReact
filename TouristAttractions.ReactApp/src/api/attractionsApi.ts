import { http } from "./httpClient";
import type { Attraction } from "../models/types";

export async function getAllAttractions(): Promise<Attraction[]> {
    return await http<Attraction[]>("/api/attractions");
}

export async function getAttractionById(id: string): Promise<Attraction> {
    return await http<Attraction>(`/api/attractions/${id}`);
}

export async function createAttraction(
    attraction: Partial<Attraction>
): Promise<Attraction> {
    return await http<Attraction>("/api/attractions", {
        method: "POST",
        body: JSON.stringify(attraction),
    });
}
