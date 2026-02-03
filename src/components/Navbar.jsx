import { Link } from 'react-router-dom';
import { useState } from 'react';

const Navbar = () => {
    const [isOpen, setIsOpen] = useState(false);

    return (
        <nav className="bg-white shadow-md sticky top-0 z-50">
            <div className="container mx-auto px-4">
                <div className="flex justify-between items-center h-16">
                    <Link to="/" className="flex items-center space-x-2">
                        <span className="text-2xl font-bold font-heading text-primary">NanoConnect</span>
                    </Link>

                    <div className="hidden md:flex items-center space-x-8">
                        <Link to="/" className="text-gray-600 hover:text-primary font-medium transition-colors">Home</Link>
                        <Link to="/about" className="text-gray-600 hover:text-primary font-medium transition-colors">About</Link>
                        <Link to="/influencers" className="text-gray-600 hover:text-primary font-medium transition-colors">Influencers</Link>
                        <Link to="/login" className="bg-primary text-white px-5 py-2 rounded-full font-medium hover:bg-opacity-90 transition-transform transform hover:scale-105 active:scale-95 shadow-sm">
                            Login
                        </Link>
                    </div>

                    <div className="md:hidden">
                        <button onClick={() => setIsOpen(!isOpen)} className="text-gray-600 hover:text-primary focus:outline-none">
                            <svg className="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                {isOpen ? (
                                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
                                ) : (
                                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 6h16M4 12h16M4 18h16" />
                                )}
                            </svg>
                        </button>
                    </div>
                </div>

                {isOpen && (
                    <div className="md:hidden pb-4">
                        <div className="flex flex-col space-y-2">
                            <Link to="/" className="block px-3 py-2 text-gray-600 hover:bg-surface hover:text-primary rounded-md" onClick={() => setIsOpen(false)}>Home</Link>
                            <Link to="/about" className="block px-3 py-2 text-gray-600 hover:bg-surface hover:text-primary rounded-md" onClick={() => setIsOpen(false)}>About</Link>
                            <Link to="/influencers" className="block px-3 py-2 text-gray-600 hover:bg-surface hover:text-primary rounded-md" onClick={() => setIsOpen(false)}>Influencers</Link>
                            <Link to="/login" className="block px-3 py-2 text-primary font-medium hover:bg-surface rounded-md" onClick={() => setIsOpen(false)}>Login</Link>
                        </div>
                    </div>
                )}
            </div>
        </nav>
    );
};

export default Navbar;
