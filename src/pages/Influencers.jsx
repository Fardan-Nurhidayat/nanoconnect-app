import { useState } from "react";

const Influencers = () => {
    const [filter, setFilter] = useState("all");

    return (
        <div className="container mx-auto px-4 py-12">
            <div className="flex flex-col md:flex-row justify-between items-center mb-8">
                <h1 className="text-3xl font-bold font-heading">Find Influencers</h1>
                <div className="flex space-x-2 mt-4 md:mt-0">
                    <button className="px-4 py-2 rounded-full bg-primary text-white text-sm font-medium">All</button>
                    <button className="px-4 py-2 rounded-full bg-gray-100 text-gray-600 hover:bg-gray-200 text-sm font-medium">Food</button>
                    <button className="px-4 py-2 rounded-full bg-gray-100 text-gray-600 hover:bg-gray-200 text-sm font-medium">Fashion</button>
                    <button className="px-4 py-2 rounded-full bg-gray-100 text-gray-600 hover:bg-gray-200 text-sm font-medium">Lifestyle</button>
                </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
                {[1, 2, 3, 4, 5, 6, 7, 8].map((item) => (
                    <div key={item} className="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden hover:shadow-md transition-shadow">
                        <div className="h-48 bg-gray-200 w-full relative">
                            {/* Image Placeholder */}
                            <div className="absolute inset-0 flex items-center justify-center text-gray-400">
                                User Image
                            </div>
                        </div>
                        <div className="p-4">
                            <h3 className="font-bold text-lg mb-1">Creator Name {item}</h3>
                            <p className="text-sm text-gray-500 mb-3">Lifestyle • Jakarta</p>
                            <div className="flex justify-between items-center text-sm">
                                <span className="text-primary font-medium">15k Followers</span>
                                <span className="bg-surface text-primary px-2 py-1 rounded text-xs">4.9 ★</span>
                            </div>
                        </div>
                    </div>
                ))}
            </div>
        </div>
    );
};

export default Influencers;
