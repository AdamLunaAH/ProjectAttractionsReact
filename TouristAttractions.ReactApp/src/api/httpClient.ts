const API_BASE_URL = import.meta.env.VITE_API_URL || "https://localhost:7066";

interface RequestOptions extends RequestInit {
    // optional: helps us type the expected return value
    parseJson?: boolean;
}

/**
 * Generic typed fetch wrapper
 */
export async function http<T>(
    endpoint: string,
    options: RequestOptions = {}
): Promise<T> {
    const { parseJson = true, headers, ...fetchOptions } = options;

    const response = await fetch(`${API_BASE_URL}${endpoint}`, {
        headers: {
            "Content-Type": "application/json",
            ...headers,
        },
        ...fetchOptions,
    });

    if (!response.ok) {
        const message = await response.text();
        throw new Error(`HTTP ${response.status}: ${message}`);
    }

    return parseJson ? response.json() : (undefined as unknown as T);
}
