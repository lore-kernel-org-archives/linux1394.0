In-Reply-To: <67BDC44EE870F04183CA36084D53EA9B1189AFE0@fl51m01a.space.honeywell.com>
References: <67BDC44EE870F04183CA36084D53EA9B1189AFE0@fl51m01a.space.honeywell.com>
Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <9335105422a2c5539976ab062b1258c8@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: Help with raw1394 isoch receive
Content-Type: multipart/mixed;
	boundary="Apple-Mail-2-404203438"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 28 16:22:19 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Satinoff, Brianna (FL51)" <Brianna.Satinoff@honeywell.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--Apple-Mail-2-404203438
Content-Type: text/plain;
	format="flowed";
	charset="US-ASCII";
	delsp="yes"
Content-Transfer-Encoding: 7bit

Brianna,

Hope you don't mind that CC'd back to the list, this kind of info's  
good to have in the archives. :)

On Jul 28, 2005, at 11:57, Satinoff, Brianna (FL51) wrote:

> I also wanted to mention that I've just tried all your suggestions and,
> although the poll thing does work, the same 2 error messages are still
> appearing and raw1394_loop_iterate() always times out. :-/ Any other  
> ideas?
>

Sorry it's still breaking. You're errors are a bit of an enigma to me.  
I've not seen those in this context before. Some thoughts:

1) Are you using the mindready card in your HP development station?  
Long ago when we started down the 1394 path, we used their stuff under  
QNX. They were the only game in town for QNX. Ironically, their (very  
expensive) cards didn't work under Linux. So we just use off the shelf  
ones. That said, I've discovered that 1394 ohci cards are kind of like  
modems, they're not all truly compliant and their vendors cover those  
up with drivers that only run on Windows platforms. Of late, we've been  
migrating to a card made by Belkin, they seem to be in all Staples  
stores. It's been really pretty solid for us. It uses the agere chip.  
Bottom line, it could simply that you've got a card that's not playing  
well with Linux.

2) I've not used RH, we're a Debian shop. I know that the libraw  
package for Debian testing is woefully out of date. You might want to  
try and verify you've got the right driver/libraw loaded. And maybe to  
be sure, just download them and build them yourself.

3) Attached is a bzipball of my "firewire" directory. This is where I  
put all of my little example/test/play programs. Some were done by us  
here at Key. Dan Maas did some of them. You may want with them, to get  
2 linux boxen (leave your embedded thing out), and just get them  
talking via firewire. The simplest is howdysend/howdyget. The idea is  
use run one on one box, and the other on the other. And you watch them  
talking. multisend is sample program which sends on multiple handles,  
but all from the same thread, using poll to keep them interleaved. I  
usually run multiget on the otherside with this guy. It shows an  
example of the multi-recieve mode that one can use. satget/satsend are  
glorified versions of howdysend/howdyget, which demonstrate loading the  
bus up to maximum isochronous bandwidth. lotsasend, is a reader/writer  
in one. It's a variant that can send and  receive on multiple threads.  
I use it for stress testing some of the failure modes we've found over  
the months. Hope you find an example in there that helps.

4) I don't know if your company is planning on doing a lot with this.  
Are you dead sure that the VxWorks device is really sending isoch data?  
If not sure (maybe this is a new product in development?), then you may  
want to look at something like a Firewire inspector (
http://www.lecroy.com/tm/products/ProtocolAnalyzers/fireinspector.asp? 
menuid=59). Kind of expensive to rent (really expensive to buy), but  
it's paid for itself big time for us, just as a "second opinion" of  
what's going on on the bus.

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.




-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm

--Apple-Mail-2-404203438
Content-Type: application/octet-stream;
	name="firewire.tbz";
	x-unix-mode="0644"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename=firewire.tbz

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
fKmrAMgAAA==

--Apple-Mail-2-404203438
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit





-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm

--Apple-Mail-2-404203438--




