Subject: Re: Endianess Question?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3E664CFD.7080501@keyww.com>
References: <3E664CFD.7080501@keyww.com>
Message-Id: <1046896914.1703.219.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 12:43:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>, David Seymour <dseymour@keyww.com>

Travis,
I seem to recall from a previous posting that your using TI's TSB12LV32
chip for some of your stuff.  If you are using this chip, then I can
understand the results you are getting with the words being swapped
rather than the bytes.  That chip has a 16 bit wide data path, so each
register access requires 2 reads/writes (once for the most significant
word and once for the least significant word).

If you could describe your HW setup (CPU, 1394 chip set, etc.) in more
detail, I could probably give you a better answer.


On Wed, 2003-03-05 at 11:16, Travis Griggs wrote:
> Something weird is going on, any insight any can offer to clarify it 
> would be greatly appreciated.
> 
> We're developing this device that spews isoc data via a 1394 link layer. 
> It's all fpga programming done by our sparkies. We were interfacing to a 
> QNX driver/program with a Mindready 1394 card. In that world, we found 
> that the original implementation, was word backwards. IOW, where we 
> expected 0x01020304 in the data we were seeing 0x03040102. So they 
> changed some interface stuff and then it came out right. Now that our 
> Linux solution is gaining steam, we hooked up a Linux box to the device 
> the other day. Guess what. It's backwards! IOW, the original FPGA/link 
> layer configuration of the embedded device would have been fine for it. 
> I know that the bus has some ability to adapt to different endianness, 
> but I'm not sure how that affects this, and I thought it was byte 
> endianess, not word endianness. These are the exact same computers, just 
> with different OSes and different cards. I do know that I was never able 
> to get the Mindready card to work under Linux. Maybe it's screwy? I have 
> been able to use 3 other "off-the-shelf" cards fine though. Any 
> insight/knowledge/etc anyone has that might help would be much 
> appreciated. We'll probably reprogram the FPGA to switch it to the 
> original... but we'd like to understand why we're seeing this difference 
> a bit better.
> 
> -- 
> Travis Griggs
> Key Technology
> One Man's Pink Plane is Another Man's Blue Plane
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




