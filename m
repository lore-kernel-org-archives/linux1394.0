Subject: Re: Isochronous resource manager interoperability
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3E65ACB7.5070209@animats.com>
References: <3E65ACB7.5070209@animats.com>
Message-Id: <1046884439.1703.154.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 09:15:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Nagle <nagle@animats.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-03-04 at 23:52, John Nagle wrote:
>    I've been implementing an IEEE-1394 driver for QNX,
> and I'm looking at how some things were done in the
> Linux driver.  So I'd appreciate advice on the following
> subjects:
> 
>    1.	Is the current Linux support for isochronous
> 	channel allocation working correctly for both
> 	the case where the channel requester is the
> 	IRM and when some other node is the IRM?
> 	I've read the discussions on the mailing list,
> 	but it wasn't clear if all the problems were
> 	finally resolved.

There's 2 parts to proper IRM support.  First is that a node can support
being an IRM and the other is a node properly allocating resources from
the IRM.  From what I can tell, the Linux stack supports most of the
capabilities of being an IRM node (that is it has all the resource
allocation registers).

Also, from what I can tell, it is up to the user space applications
under Linux to allocate the requisite resources properly as that is the
responsibility of the protocol involved.  Maybe the guys on the
audio/video stuff can correct me here.

> 
>    2.	Have any problems been observed when the
> 	IRM is a Windows 2000 machine?  I have
> 	a Win2K machine, a QNX machine, and two
> 	cameras on the same bus, and when I
> 	let the Windows machine start up a camera,
> 	it appears to use isochronous channel 0,
> 	but clears bit 63 of the CHANNELS_AVAILABLE
> 	register.  Is Windows doing something wrong
> 	here?  If Windows is backwards, things will, of
> 	course, work fine in all-Windows environments,
> 	but may clash with other systems.
> 	(Then again, I may be doing something wrong.)

If you mean bit 63 as the most significant bit of the 64 bit register
then, yes, Win2K is allocating the channel correctly.  Channel 0 is the
MSB of Channels_Available_Hi, channel 31 is the LSB of
Channels_Avalaible_Hi, channel 32 is the MSB of Channels_Available_Lo,
and channel 63 is the LSB of Channels_Available_Lo.

The 1394 spec. typically defines bit 0 as the MSB of register.  The LSB
of a register is defined as either 31 for 32 bit registers or 63 for 64
bit registers.


> 
>    			John Nagle
> 			Animats
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Etnus, makers of TotalView, The debugger 
> for complex code. Debugging C/C++ programs can leave you feeling lost and 
> disoriented. TotalView can help you find your way. Available on major UNIX 
> and Linux platforms. Try it free. www.etnus.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




