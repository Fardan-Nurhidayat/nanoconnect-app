import { Link } from 'react-router-dom';

const Footer = () => {
    return (
        <footer className="bg-secondary text-white pt-10 pb-6">
            <div className="container mx-auto px-4">
                <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
                    <div>
                        <h3 className="text-xl font-bold font-heading mb-4 text-white">NanoConnect</h3>
                        <p className="text-gray-200 text-sm">
                            Connecting SMEs with Nano Influencers for effective and affordable marketing campaigns.
                        </p>
                    </div>

                    <div>
                        <h4 className="text-lg font-bold mb-4 font-heading">Platform</h4>
                        <ul className="space-y-2 text-sm text-gray-200">
                            <li><Link to="/about" className="hover:text-surface transition-colors">About Us</Link></li>
                            <li><Link to="/influencers" className="hover:text-surface transition-colors">Browse Influencers</Link></li>
                            <li><Link to="/how-it-works" className="hover:text-surface transition-colors">How It Works</Link></li>
                        </ul>
                    </div>

                    <div>
                        <h4 className="text-lg font-bold mb-4 font-heading">Support</h4>
                        <ul className="space-y-2 text-sm text-gray-200">
                            <li><Link to="/faq" className="hover:text-surface transition-colors">FAQ</Link></li>
                            <li><Link to="/contact" className="hover:text-surface transition-colors">Contact Us</Link></li>
                            <li><Link to="/terms" className="hover:text-surface transition-colors">Terms & Conditions</Link></li>
                            <li><Link to="/privacy" className="hover:text-surface transition-colors">Privacy Policy</Link></li>
                        </ul>
                    </div>

                    <div>
                        <h4 className="text-lg font-bold mb-4 font-heading">Contact</h4>
                        <p className="text-sm text-gray-200 mb-2">Email: hello@nanoconnect.id</p>
                        <p className="text-sm text-gray-200">Phone: +62 812 3456 7890</p>
                    </div>
                </div>

                <div className="border-t border-gray-500 mt-8 pt-6 text-center text-sm text-gray-300">
                    &copy; {new Date().getFullYear()} NanoConnect. All rights reserved.
                </div>
            </div>
        </footer>
    );
};

export default Footer;
