Message-ID: <41E28C6B.6040407@comcast.net>
From: Kyle Davenport <kdavenpo@comcast.net>
MIME-Version: 1.0
Subject: Re: capturing Motorola DCT-6200 cable box?
References: <41E0C340.9000802@comcast.net> <20050109184936.GA23018@fog.sekrit.org>
In-Reply-To: <20050109184936.GA23018@fog.sekrit.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 10 06:11:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gerald Britton <gbritton@doomcom.org>
Cc: kino-dev@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

That's curious since these people seem to have it working: 
http://www.avsforum.com/avs-vb/showthread.php?s=ed37ae33fce55e638863c85df9c33da6&postid=3303967&highlight=ddr1394#post3303967

I am also using a modified ddr1394 (changed both vendor-id and model-id)

Using their procedure tho, I still get "Could not find any AV/C devices 
on the 1394 bus." from dvcont (libavc1394 CVS)

And at that point ddr1394 will pop up with "subunit type 0x06 not supported"

What's especially irritating is that out of hundreds of attempts, it 
recorded a few seconds and then a minute once.

I tried to check out mpg1394grab but the link gives me permission denied.

Kyle


Gerald Britton wrote:

>The DCT-6200 is not a DV device.  The device follows a different set of the
>same standards i believe.  I had success capturing from mine by using the
>mpg1394grab tool for capture, and the ddr1394 library and tools for
>control.  I had to modify ddr1394 with a bit of a hack similar to that XP
>hack (the device doesn't fully advertise its capabilities i think).  I got
>the device to spit out the mpeg stream over the firewire and it played fine
>in xine.  On a highdef channel, i got the full highdef atsc stream, and on
>a standard def channel, I got an ordinary mpeg stream.
>
>However, it only gives me a clear stream on channels where the 5C
>encryption is disabled.  This can be checked by tuning the DCT-6200 to a
>channel, turning the unit off, then pushting the "select" or "menu" button
>(i forget which) to put it into the debug menu.  One of the submenus in
>that will list stats of the currently tuned channel including encryption.
>The encryption system involves key negotiation (using public key crypto)
>between 2 devices before the sending device releases the currently in-use
>scrambling key (and it uses AES encryption, so you're not likely to break
>that).  I stopped bothering investigating the software further when I found
>80% or so of my cable channels had this encryption enabled.
>
>mpg1394grab: http://kino.schirmacher.de/article/view/54/1/11/
>ddr1394: http://www.linux1394.org/viewcvs/ddr1394/trunk/
>
>				-- Gerald
>
>On Sat, Jan 08, 2005 at 11:38:08PM -0600, Kyle Davenport wrote:
>  
>
>>I'm not the first to ask, but I was wondering what I could try to enable 
>>capturing the raw mpeg2 stream which the dct-6200 HD Digital Cable box 
>>sends over firewire.   I created a device, /dev/dv1394:
>>
>>crw-rw-rw-  1 root root 171, 32 2005-01-08 15:28 /dev/dv1394
>>
>>loaded raw1394,dv1394,ohci1394, and ieee1394 (kernel 2.6.5 on SuSE9.1)
>>
>>When I connect the firewire cable I see this in syslog:
>>kernel: ieee1394: Node added: ID:BUS[0-02:1023]  GUID[000e5cfffed86e33]
>>/sbin/hotplug[6786]: /etc/hotplug/ieee1394.agent: line 22: VENDOR_ID: 
>>Bad invocation: $VENDOR_ID is not set
>>/etc/hotplug/ieee1394.agent[6787]: ... no drivers for IEEE1394 product 
>>0x000000/0x005068/0x010101
>>
>>I tried a basic dvgrab too:
>>rom1394_1 warning: read failed: 0x0000fffff0000414
>>rom1394_1 error: invalid root directory length
>>Error: no camera exists
>>
>>There is a hack for WinXP 
>>(http://www.avsforum.com/avs-vb/showthread.php?s=6d2638f798190aafd03cbff70f9be95a&threadid=403695&perpage=20&pagenumber=1)
>>which apparently works by faking a Panasonic D-VHS on the firewire bus)
>>
>>OS/X works plug-and-play.
>>
>>
>>
>>
>>-- 
>>Kyle Davenport - unix sys admin consultant - Dallas TX
>>
>>
>>
>>
>>-------------------------------------------------------
>>The SF.Net email is sponsored by: Beat the post-holiday blues
>>Get a FREE limited edition SourceForge.net t-shirt from ThinkGeek.
>>It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
>>_______________________________________________
>>mailing list linux1394-devel@lists.sourceforge.net
>>https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>>
>>    
>>
>
>  
>


-- 
Kyle Davenport - unix sys admin consultant - Dallas TX
_____________________________
All those moments will be lost in time, like tears in rain. Time to die...






