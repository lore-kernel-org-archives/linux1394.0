Message-ID: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com>
From: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Subject: RE: eth1394 link fragmentation
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----_=_NextPart_000_01C2F523.7505A580"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 28 04:14:23 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

This message is in MIME format. Since your mail reader does not understand
this format, some or all of this message may not be legible.

------_=_NextPart_000_01C2F523.7505A580
Content-Type: text/plain;
	charset="iso-8859-1"

Hi Steve,

> > To test the fragmentation handling part, we forced the 
> max_payload to 500
> > and ran ping -s 1000 .... The receiving side is dumping at 
> ping -s 2500...
> > We'll debug this further to get that working.

That's fixed now. The ping was actually runing till 25 ICMP packets were
exchanged and then the dump was happening. The reason was
priv->pdgl_sz[sid]-- was not being done when a datagram was completely
received. This was causing the count to increase till 25. And then it was
trying to remove the oldest datagram when the list's actually empty...

Attached is a patch with the above fix and the tab setting corrected.

With respect to RFC compliance, I guess the next important thing to do would
be get the Config-Rom support in, i.e. IP/1394 driver should create the unit
directory as defined in the RFC.

Cheers,
Rampi

> -----Original Message-----
> From: Steve Kinneberg [mailto:kinnebergsteve@acmsystems.com]
> Sent: Thursday, March 27, 2003 3:06 AM
> To: KR,RAMAPRASAD (HP-India,ex2)
> Cc: Linux1394dev
> Subject: RE: eth1394 link fragmentation
> 
> 
> Rampi,
> Thanks for looking at this!  Unfortunately, I'm still working on some
> other stuff at the moment so I can't give your patch the 
> attention that
> it deserves right now.  Hopefully others on this list will be able to
> look it over and give you more feedback.  Regardless, I will 
> definitely
> look at it when I get the chance.
> 
> On Wed, 2003-03-26 at 05:45, KR,RAMAPRASAD (HP-India,ex2) wrote:
> > Hi Steve,
> > 
> > Attached is a patch which fixes the problem that you have 
> mentioned and we
> > have also tested the fragmentation handling to some extent. 
> Thanks to your
> > patch, we only had to change a few small things. Please let 
> me know your
> > comments on the changes.
> > 
> > [We applied your patch to a 845 version from the linux-2.4 
> branch and worked
> > on that code. We are running this on 2.4.20 kernel on x86]
> > 
> > To test the fragmentation handling part, we forced the 
> max_payload to 500
> > and ran ping -s 1000 .... The receiving side is dumping at 
> ping -s 2500...
> > We'll debug this further to get that working.
> > 
> > One unrelated change you will see in that attached patch is
> > ether1394_init_bc() function. This is a new function which 
> contains the same
> > code from transmit function with respect broadcast_channel 
> initialization.
> > The change is that this function is being called in the 
> ether1394_open() as
> > well. 
> 
> I put that functionality at the start of transmit as 
> basically a hack to
> get around a different problem regarding the timing between when a bus
> reset occurred that would clear the valid bit of the BROADCAST_CHANNEL
> and when the IRM would set the valid bit in the BROADCAST_CHANNEL. 
> Ideally, it would be nice to get notified when that bit is set rather
> than check on our first transmit.  However, putting an 
> explicit hook in
> the ieee1394 core for just this is a very good solution either.
> 
> Maybe a tasklet can be created that would run X amount of time after a
> bus reset that will check the validity bit and enable the iso receive
> stuff.
> 
> Also, since ether1394_init_bc() is based on code at the 
> beginning of the
> transmit function, why not remove the code at the beginning 
> of transmit
> function and call your new function instead.  That way if 
> there is a bug
> in that code, you don't have to remember to change it in 2 places and
> you reduce code bloat.
> 
> > 
> > This had to be done as, in the previous case that was being 
> executed only on
> > the first transmit. And for some reason, an ARP packet is 
> not being sent out
> > on "ifup eth1" => the bc initialization stuff not happening 
> until the first
> > ping starts. And in some of our tests when we started 
> simulataneous pings
> > from the 2 nodes, we got a crash. Calling that 
> ether1394_init_bc function in
> > open as well, seemed to solve that problem. But I am not 
> sure whether that's
> > a correct fix. If we can figure out why an ARP is not being 
> sent on ifup,
> > then I feel that would be the correct fix.
> 
> Calling it in the open should be OK for now, however, this 
> may change. 
> When code gets added to put the proper ConfigROM entry in the 
> ConfigROM,
> a bus reset will (need to) be generated for the new entry to take
> effect.  Initializing the iso channel as the result of a bus reset
> action will be better.
> 
> As a side note, having the the broadcast channel receive code 
> in eth1394
> is actually the wrong place.  There are potentially other 
> protocols that
> could make use of GASP format data sent via the broadcast channel.  It
> is my intent that GASP reception on the broadcast channel get 
> moved into
> the ieee1394 core layer with hooks that a protocol level driver could
> use to get its data.  Also, by eventually moving the broadcast channel
> data handling to the ieee1394 core layer, it should be easier to hook
> into when the validity bit gets set.
> 
> 
> > ps: This is the first time I am sending out a patch here. I 
> used "diff
> > -Naur" command to generate the patch file. Do let me know 
> whether that's
> > correct.
> 
> Those options should be fine.  You may want to ensure that 
> you are using
> tab characters in the code you change for indenting.  The 
> code you added
> uses 4 spaces for each indent level.  The rest of the code is 
> formatted
> with tabs stopping at every 8th column (i.e., 8 space tab stops).  (I
> personally don't care for tab characters but all the files in 
> the linux
> 1394 code uses them and its more important to follow existing coding
> styles.)
> 
> Thanks again for looking at the fragmentation changes.
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve@acmsystems.com
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by:
> The Definitive IT and Networking Event. Be There!
> NetWorld+Interop Las Vegas 2003 -- Register today!
> http://ads.sourceforge.net/cgi-bin/redirect.pl?keyn0001en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 


------_=_NextPart_000_01C2F523.7505A580
Content-Type: application/octet-stream;
	name="link_frag.patch.gz"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="link_frag.patch.gz"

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

------_=_NextPart_000_01C2F523.7505A580--



