Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <20040303080135.8337.qmail@web60305.mail.yahoo.com>
References: <20040303080135.8337.qmail@web60305.mail.yahoo.com>
Message-Id: <1078340597.2480.31.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  3 11:18:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Girish Wadhwani <gwadh@yahoo.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-03-03 at 00:01, Girish Wadhwani wrote:

> Do you mean something like the NDIS wrapper? 

Since I'm not a developer I don't want to comment on htis stuff as I
don't understand it.

The two examples I was thinking of come from the other audio stuff I've
used under Alsa:

1) The MidiMan USB MidiSport devices use firmware. The USB hotplug stuff
is set up to somehow detect the device ID of the USB devices and then
send the device its firmware over the USB cable each time you plug the
device in. I see this as an exact parallel to what you are taking about
the the 410. If the hotplug stuff can see the 410 on the 1394 bus, then
some program (it exists today or it doesn't, I don't know) could send
your firmware to the 410.

2) A less parallel example would be the use of Sound Fonts in sound
cards. In this case there is a program called sfxload (I think) that is
run from the command line and which sends this data to RAM sitting in
the sound card. At this point if the sound card is given a MIDI event it
then has a sound font loaded and can create a sound.

> 
> If we get lucky, maybe the firmware is a separate file
> on Windows. We could just use the file directly and
> send it to the device. 

This is the way the MidiMan stuff was done, or at least I think it was.
It's possible that Jaroslav of Clemens stripped the firmware out of the
driver. That level I don't know.

> I tried searching a little on a
> Windows machine on which the driver was installed but
> I am not familiar enough Windows. 
> 
> Another option I was considering was to obtain the
> firmware through sniffing and then using that.  

You may find the firmware is encrypted as it crosses the bus and that
sniffing does you no good..

Why does it have to be so much like spy work? How about writing an email
to the support group at MidiMan, telling them that you're working with
people to get the 410 running under Linux and just ask them for the
firmware? They have no reason that I know of to stop you from running
under Linux. Some companies are actually quite friendly to Linux
developers. (RME, ATI, etc.)

Write your letter and copy a few of our email addresses on the letter.
You have my permission. Maybe Dan, Ben, Stefan and a few others wouldn't
have a problem with this. We're a group. It's not just you. It will
likely look a bit better than just an email coming from one guy.

Just my 2 cents...

Good luck,
Mark
> 
> -Girish 
> 
> 
> __________________________________
> Do you Yahoo!?
> Yahoo! Search - Find what youre looking for faster
> http://search.yahoo.com
> 
> 
> -------------------------------------------------------
> SF.Net is sponsored by: Speed Start Your Linux Apps Now.
> Build and deploy apps & Web services for Linux with
> a free DVD software kit from IBM. Click Now!
> http://ads.osdn.com/?ad_id=1356&alloc_id=3438&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




