import React, { useEffect, useState } from "react";
import type { Attraction } from "../models/types";
import { getAllAttractions } from "../api/attractionsApi";

const AttractionsList: React.FC = () => {
    const [attractions, setAttractions] = useState<Attraction[]>([]);
    const [error, setError] = useState<string | null>(null);
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        getAllAttractions()
            .then(setAttractions)
            .catch((err) => setError(err.message))
            .finally(() => setLoading(false));
    }, []);

    if (loading) return <p>Loading...</p>;
    if (error) return <p className="text-danger">Error: {error}</p>;

    return (
        <div className="container mt-4">
            <h2>Tourist Attractions</h2>
            <ul className="list-group">
                {attractions.map((a) => (
                    <li key={a.attractionId} className="list-group-item">
                        <h5>{a.attractionName}</h5>
                        <p>{a.attractionDescription}</p>
                        {a.attractionAddresses && (
                            <small className="text-muted">
                                {a.attractionAddresses.cityPlace},{" "}
                                {a.attractionAddresses.country}
                            </small>
                        )}
                    </li>
                ))}
            </ul>
        </div>
    );
};

export default AttractionsList;
