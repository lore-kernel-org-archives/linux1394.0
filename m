From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Do I have an IRM problem?
Message-Id: <LCEIIHMNDMMNBIKJGOEKOEFKDKAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <3EA4696C.2080701@keyww.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 22 10:58:08 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Does the driver keep setting the Root Holdoff bit after every bus reset?
The Root Holdoff Bit is not sticky, i.e. it only persists across one bus
reset.  Part of the bus reset handler should be to check for root
(everytime), if not root it should send a phy config packet setting RHB and
cause a bus reset.

/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Travis
Griggs
Sent: Monday, April 21, 2003 3:58 PM
To: Linux1394-Devel
Subject: Re: Do I have an IRM problem?


Dan Dennedy wrote:
> On Mon, 2003-04-21 at 14:34, Travis Griggs wrote:
>  > So, for the naive, how exactly is this done? This is something I pass
>  > during a module load? I just list the 3 1394 modules in /etc/modules
and
>  > let the system do the rest. Is this something I can do in there? Or is
>  > this a compilation thing?
>
> for Debian, you can add the module parameter to ohci1394 in
> /etc/modules:
> ohci1394 attempt_root=1

I thought this worked. It looked like it was. But under further testing,
it didn't seem to hold up (sorry for the premature positive report Dan,
though I'm still just as greatful).

Any ideas would be greatly appreciated. Is it likely that coming current
would maybe solve the problem? I'm about a month or so old, since I
sync'ed last. Is it likely that it'll actually work right away though?
Last time I upgraded, there was some things that hadn't been fixed back
up yet, so I'm a bit leary.

--
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane



-------------------------------------------------------
This sf.net email is sponsored by:ThinkGeek
Welcome to geek heaven.
http://thinkgeek.com/sf
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




