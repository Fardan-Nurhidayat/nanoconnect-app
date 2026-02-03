import { Link } from 'react-router-dom';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faRocket, faComments, faSearch, faStar } from '@fortawesome/free-solid-svg-icons';

const Home = () => {
    return (
        <div className="bg-background">
            {/* Hero Section */}
            <section className="relative overflow-hidden bg-white py-20 lg:py-32">
                <div className="container mx-auto px-4">
                    <div className="flex flex-col lg:flex-row items-center gap-12">
                        <div className="lg:w-1/2 space-y-8 animate-fade-in-up">
                            <h1 className="text-4xl lg:text-6xl font-bold font-heading leading-tight text-gray-900">
                                Grow Your Business with <span className="text-primary">Nano Influencers</span>
                            </h1>
                            <p className="text-lg lg:text-xl text-gray-600 leading-relaxed">
                                Connect with authentic nano creators (1-20k followers) who can drive real engagement for your SME. Affordable, effective, and trusted.
                            </p>
                            <div className="flex flex-col sm:flex-row gap-4">
                                <Link to="/influencers" className="text-center px-8 py-4 rounded-full bg-primary text-white font-bold text-lg shadow-lg hover:shadow-xl hover:bg-opacity-90 transition-all transform hover:-translate-y-1">
                                    Find Influencers
                                </Link>
                                <Link to="/about" className="text-center px-8 py-4 rounded-full bg-surface text-primary font-bold text-lg hover:bg-blue-100 transition-all">
                                    Learn More
                                </Link>
                            </div>
                            <div className="pt-8 flex items-center gap-4 text-sm text-gray-500">
                                <div className="flex -space-x-2">
                                    <div className="w-10 h-10 rounded-full bg-gray-300 border-2 border-white flex items-center justify-center text-xs font-bold text-white">A</div>
                                    <div className="w-10 h-10 rounded-full bg-gray-400 border-2 border-white flex items-center justify-center text-xs font-bold text-white">B</div>
                                    <div className="w-10 h-10 rounded-full bg-gray-500 border-2 border-white flex items-center justify-center text-xs font-bold text-white">C</div>
                                </div>
                                <p>Trusted by 500+ SMEs & Creators</p>
                            </div>
                        </div>
                        <div className="lg:w-1/2 relative">
                            {/* Decorative blobs */}
                            <div className="absolute top-0 right-0 -mr-20 -mt-20 w-72 h-72 bg-accent opacity-20 rounded-full blur-3xl"></div>
                            <div className="absolute bottom-0 left-0 -ml-20 -mb-20 w-72 h-72 bg-primary opacity-20 rounded-full blur-3xl"></div>

                            <img src="/hero.png" alt="NanoConnect Marketing" className="relative z-10 w-full hover:scale-105 transition-transform duration-500" />
                        </div>
                    </div>
                </div>
            </section>

            {/* Features Section */}
            <section className="py-20 bg-surface bg-opacity-30">
                <div className="container mx-auto px-4">
                    <div className="text-center max-w-3xl mx-auto mb-16">
                        <h2 className="text-3xl lg:text-4xl font-bold font-heading mb-4 text-gray-900">Why Choose NanoConnect?</h2>
                        <p className="text-gray-600 text-lg">We provide the best tools to help you succeed in influencer marketing.</p>
                    </div>

                    <div className="grid md:grid-cols-2 lg:grid-cols-4 gap-8">
                        <FeatureCard
                            icon={faSearch}
                            title="Smart Matching"
                            desc="Our algorithm finds the perfect influencer for your specific niche and budget."
                            color="text-primary"
                        />
                        <FeatureCard
                            icon={faComments}
                            title="Direct Chat"
                            desc="Communicate directly with creators to discuss your campaign vision."
                            color="text-accent"
                        />
                        <FeatureCard
                            icon={faRocket}
                            title="Easy Ordering"
                            desc="Seamless ordering process with secure payment protection."
                            color="text-blue-500"
                        />
                        <FeatureCard
                            icon={faStar}
                            title="Verified Reviews"
                            desc="Transparent rating system to ensure quality and trust."
                            color="text-yellow-500"
                        />
                    </div>
                </div>
            </section>

            {/* Categories / Services Section */}
            <section className="py-20 bg-white">
                <div className="container mx-auto px-4">
                    <h2 className="text-3xl font-bold font-heading text-center mb-12">Popular Services</h2>
                    <div className="grid md:grid-cols-3 gap-8">
                        <ServiceCard title="UGC Content Creation" price="Start from Rp 10K" desc="Authentic user-generated videos for your brand." />
                        <ServiceCard title="Product Review" price="Start from Rp 20K" desc="Honest reviews posted on influencer feeds." />
                        <ServiceCard title="Visit / Event Coverage" price="Start from Rp 50K" desc="Influencers visit your store and cover the experience." />
                    </div>
                </div>
            </section>

            {/* CTA */}
            <section className="py-20 bg-primary text-white">
                <div className="container mx-auto px-4 text-center">
                    <h2 className="text-3xl lg:text-4xl font-bold mb-6">Ready to Boost Your Brand?</h2>
                    <p className="text-xl mb-8 opacity-90 max-w-2xl mx-auto">Join NanoConnect today and start collaborating with thousands of talented creators.</p>
                    <Link to="/login" className="bg-white text-primary px-10 py-4 rounded-full font-bold text-lg shadow-lg hover:bg-gray-100 transition-colors">
                        Get Started Now
                    </Link>
                </div>
            </section>
        </div>
    );
};

const FeatureCard = ({ icon, title, desc, color }) => (
    <div className="bg-white p-8 rounded-2xl shadow-sm hover:shadow-md transition-shadow duration-300 border border-gray-100">
        <div className={`w-14 h-14 rounded-xl bg-gray-50 flex items-center justify-center mb-6 ${color}`}>
            <FontAwesomeIcon icon={icon} className="text-2xl" />
        </div>
        <h3 className="text-xl font-bold mb-3 font-heading">{title}</h3>
        <p className="text-gray-600 leading-relaxed">{desc}</p>
    </div>
);

const ServiceCard = ({ title, price, desc }) => (
    <div className="p-6 rounded-2xl bg-surface bg-opacity-50 border border-blue-100 hover:border-primary transition-colors cursor-pointer group">
        <h3 className="text-xl font-bold mb-2 group-hover:text-primary transition-colors">{title}</h3>
        <p className="text-primary font-bold mb-3">{price}</p>
        <p className="text-gray-600 text-sm">{desc}</p>
    </div>
);

export default Home;
