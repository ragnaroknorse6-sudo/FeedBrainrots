const ln=(d,w=6,c='#25444d')=>`<path d="${d}" fill="none" stroke="${c}" stroke-width="${w}" stroke-linecap="round" stroke-linejoin="round"/>`;
Object.assign(A,{
burger:`<path d="M5 22c0-10 9-16 19-16s19 6 19 16z" fill="#ffc95c"/><path d="M13 15h.1M22 11h.1M32 15h.1" stroke="#fffaf0" stroke-width="3" stroke-linecap="round"/><path d="M4 25h40l-4 5-5-3-6 4-5-4-6 4-5-4-5 3z" fill="#7fc46a"/><rect x="6" y="30" width="36" height="6" rx="3" fill="#a5694a"/><path d="M6 36h36c0 5-4 7-8 7H14c-4 0-8-2-8-7z" fill="#ffd679"/>`,
luckytaco:A.taco+`<circle cx="36" cy="11" r="4" fill="#48b893"/><circle cx="42" cy="15" r="4" fill="#48b893"/><circle cx="36" cy="19" r="4" fill="#48b893"/>`,
bow:`<path d="M12 6c22 2 28 14 30 32" fill="none" stroke="#d99b68" stroke-width="6" stroke-linecap="round"/><path d="M12 6l30 32" stroke="#5f7a80" stroke-width="2"/><path d="M8 40L37 12" stroke="#6bbfe4" stroke-width="4" stroke-linecap="round"/><path d="M40 8l-2 10-8-8z" fill="#ff9d8a"/>`,
hammer:`<path d="M23 20h7v22a3 3 0 0 1-7 0z" fill="#d99b68"/><rect x="7" y="5" width="36" height="18" rx="8" fill="#ff9d8a"/><rect x="7" y="5" width="10" height="18" rx="5" fill="#ffc3b6"/>`,
trail:`<path d="M4 38C16 38 14 14 30 14" fill="none" stroke="#c3b0f2" stroke-width="7" stroke-linecap="round"/><path d="M4 30C14 30 14 8 30 8" fill="none" stroke="#8fd0ee" stroke-width="5" stroke-linecap="round"/><path d="M37 3l3 6 6 1-4.500 4.500 1 6.500-5.500-3-5.500 3 1-6.500L28 10l6-1z" fill="#ffd679"/>`,
skin:`<path d="M24 5a19 19 0 1 0 0 38c4 0 5-3 4-6-1-4 2-6 6-6h4c4 0 5-4 5-8C43 13 34 5 24 5z" fill="#ffe3b0"/><circle cx="15" cy="21" r="4" fill="#ff9d8a"/><circle cx="23" cy="13" r="4" fill="#6fd3b0"/><circle cx="33" cy="17" r="4" fill="#8fd0ee"/><circle cx="16" cy="31" r="4" fill="#c3b0f2"/>`,
lock:`<path d="M14 22v-7a10 10 0 0 1 20 0v7" fill="none" stroke="#9db4b8" stroke-width="5"/><rect x="8" y="20" width="32" height="24" rx="8" fill="#ffd679"/><circle cx="24" cy="30" r="3.500" fill="#25444d"/><path d="M24 31v6" stroke="#25444d" stroke-width="3.500" stroke-linecap="round"/>`,
star:`<path d="M24 4l6 13 14 1.500-10.500 9.500 3 14L24 35l-12.500 7 3-14L4 18.500 18 17z" fill="#ffd679" stroke="#ffd679" stroke-width="3" stroke-linejoin="round"/>`,
clock:`<circle cx="24" cy="24" r="19" fill="#fffdf8"/><circle cx="24" cy="24" r="17" fill="none" stroke="#8fd0ee" stroke-width="5"/>`+ln('M24 14v11l7 4',4),
bell:`<path d="M24 5c-9 0-13 7-13 15 0 9-4 11-4 15h34c0-4-4-6-4-15 0-8-4-15-13-15z" fill="#ffd679"/><circle cx="24" cy="39" r="5" fill="#ff9d8a"/>`,
eat:`<path d="M6 20h36c0 14-8 23-18 23S6 34 6 20z" fill="#ff8b78"/><path d="M6 20h36c0 4-2 6-5 6H11c-3 0-5-2-5-6z" fill="#fffaf0"/><path d="M15 36c4-5 14-5 18 0-3 4-6 6-9 6s-6-2-9-6z" fill="#ffc3b6"/>`,
fire:`<circle cx="24" cy="24" r="14" fill="none" stroke="#ff8b78" stroke-width="5"/><path d="M24 3v11M24 34v11M3 24h11M34 24h11" stroke="#25444d" stroke-width="4.500" stroke-linecap="round"/><circle cx="24" cy="24" r="3" fill="#25444d"/>`,
close:ln('M13 13l22 22M35 13L13 35'),plus:ln('M24 11v26M11 24h26'),minus:ln('M11 24h26'),back:ln('M27 11L14 24l13 13M15 24h22'),down:ln('M11 18l13 13 13-13'),check:ln('M10 25l10 10 18-21',7,'#2f9a75'),
boost:`<path d="M27 3L9 27h12l-3 18 20-26H25z" fill="#ffd679" stroke="#ffc34d" stroke-width="2.500" stroke-linejoin="round"/>`,
bubble2:`<circle cx="24" cy="24" r="21" fill="#fffaf0"/><circle cx="24" cy="24" r="20" fill="none" stroke="#a9e3d0" stroke-width="2.500"/><path d="M11 18a15 15 0 0 1 9-8" stroke="#d6f3ec" stroke-width="4" fill="none" stroke-linecap="round"/>`,
dot:`<circle cx="24" cy="24" r="17" fill="#fffaf0"/><circle cx="24" cy="24" r="12" fill="#ff8b78"/>`});
delete A.c0;delete A.c1;delete A.c2;delete A.c3;delete A.c4;
const NAMES=Object.keys(A);
