From: Gerald Britton <gbritton@doomcom.org>
Subject: Re: capturing Motorola DCT-6200 cable box?
Message-ID: <20050109184936.GA23018@fog.sekrit.org>
References: <41E0C340.9000802@comcast.net>
Mime-Version: 1.0
In-Reply-To: <41E0C340.9000802@comcast.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  9 10:50:17 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kyle Davenport <kdavenpo@comcast.net>
Cc: kino-dev@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

The DCT-6200 is not a DV device.  The device follows a different set of the
same standards i believe.  I had success capturing from mine by using the
mpg1394grab tool for capture, and the ddr1394 library and tools for
control.  I had to modify ddr1394 with a bit of a hack similar to that XP
hack (the device doesn't fully advertise its capabilities i think).  I got
the device to spit out the mpeg stream over the firewire and it played fine
in xine.  On a highdef channel, i got the full highdef atsc stream, and on
a standard def channel, I got an ordinary mpeg stream.

However, it only gives me a clear stream on channels where the 5C
encryption is disabled.  This can be checked by tuning the DCT-6200 to a
channel, turning the unit off, then pushting the "select" or "menu" button
(i forget which) to put it into the debug menu.  One of the submenus in
that will list stats of the currently tuned channel including encryption.
The encryption system involves key negotiation (using public key crypto)
between 2 devices before the sending device releases the currently in-use
scrambling key (and it uses AES encryption, so you're not likely to break
that).  I stopped bothering investigating the software further when I found
80% or so of my cable channels had this encryption enabled.

mpg1394grab: http://kino.schirmacher.de/article/view/54/1/11/
ddr1394: http://www.linux1394.org/viewcvs/ddr1394/trunk/

				-- Gerald

On Sat, Jan 08, 2005 at 11:38:08PM -0600, Kyle Davenport wrote:
> I'm not the first to ask, but I was wondering what I could try to enable 
> capturing the raw mpeg2 stream which the dct-6200 HD Digital Cable box 
> sends over firewire.   I created a device, /dev/dv1394:
> 
> crw-rw-rw-  1 root root 171, 32 2005-01-08 15:28 /dev/dv1394
> 
> loaded raw1394,dv1394,ohci1394, and ieee1394 (kernel 2.6.5 on SuSE9.1)
> 
> When I connect the firewire cable I see this in syslog:
> kernel: ieee1394: Node added: ID:BUS[0-02:1023]  GUID[000e5cfffed86e33]
> /sbin/hotplug[6786]: /etc/hotplug/ieee1394.agent: line 22: VENDOR_ID: 
> Bad invocation: $VENDOR_ID is not set
> /etc/hotplug/ieee1394.agent[6787]: ... no drivers for IEEE1394 product 
> 0x000000/0x005068/0x010101
> 
> I tried a basic dvgrab too:
> rom1394_1 warning: read failed: 0x0000fffff0000414
> rom1394_1 error: invalid root directory length
> Error: no camera exists
> 
> There is a hack for WinXP 
> (http://www.avsforum.com/avs-vb/showthread.php?s=6d2638f798190aafd03cbff70f9be95a&threadid=403695&perpage=20&pagenumber=1)
> which apparently works by faking a Panasonic D-VHS on the firewire bus)
> 
> OS/X works plug-and-play.
> 
> 
> 
> 
> -- 
> Kyle Davenport - unix sys admin consultant - Dallas TX
> 
> 
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by: Beat the post-holiday blues
> Get a FREE limited edition SourceForge.net t-shirt from ThinkGeek.
> It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 



