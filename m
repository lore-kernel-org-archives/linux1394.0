From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: asynchronous write
Message-Id: <20031204142910.78b08d39.hvilleneuve@cvds.com>
In-Reply-To: <200312041758.18292.alois.flamme@gmx.de>
References: <200312041758.18292.alois.flamme@gmx.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  4 11:33:00 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
I would suggest that you first read a little bit about FireWire in general before trying to develop an application if you are confused about isochronous and asynchronous transactions. Typically, for a DSP, you could use the isochronous mode to transfer the audio or video samples in real time. On the other hand, you would use asynchronous to send configuration and/or volume commands to the DSP for example. If you use asynchronous transactions, then you must use a specific address (like 0xFFFFF0003000 for example), but making sure this address is not the same as a reserved register.

	Hugo.



On Thu, 4 Dec 2003 17:58:18 +0100
Alois Flammensboeck <alois.flamme@gmx.de> wrote:

> Hi,
> I'd like to test asyncronous transmission with the start_write function from 
> libraw 1394, but I don't understand what address in the write function means! 
> Unfortunatly there's not very much documentation about using libraw1394 to 
> asynchronous transmission. I want to send a packet from pc a to pc b. How can 
> I do that. I don't understand that. Isochron transmission is rather simple 
> but asynchron...... I hope someone could help me, because I have to develope 
> an Firewire-Application for Communication with a DSP and I don't know if I 
> should use isochr. or asynchr. transmission. so I'd like to test it.
> 
> Thanks in advance
> Alois
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: IBM Linux Tutorials.
> Become an expert in LINUX or just sharpen your skills.  Sign up for IBM's
> Free Linux Tutorials.  Learn everything from the bash shell to sys admin.
> Click now! http://ads.osdn.com/?ad_id=1278&alloc_id=3371&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



