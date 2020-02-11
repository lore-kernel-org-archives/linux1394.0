MIME-Version: 1.0
References: <CADLDEKvqqr4bgAvAE3SC-qvYc2MSwuALKZvAyR4b8XHvQxDSjA@mail.gmail.com>
 <9374be19-91a1-8423-c402-c168c650f0e8@ladisch.de>
In-Reply-To: <9374be19-91a1-8423-c402-c168c650f0e8@ladisch.de>
From: Juerg Haefliger <juergh@gmail.com>
Date: Tue, 11 Feb 2020 10:38:13 +0100
Message-ID: <CADLDEKsRrONF0JEoXd6enndJxWL12o8gL9B482kMUst-4zmjCg@mail.gmail.com>
Subject: Re: VIA VT6307 problems
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

> > I've just purchased a firewire card based on the VIA VT6307L chip and
> > as soon as I plug in and turn on a DV camera I get repeated kernel
> > messages
> >
> > Feb  8 10:11:17  kernel: [  199.341690] firewire_core 0000:01:00.0: phy config: new root=ffc1, gap_count=5
> > Feb  8 10:11:18  kernel: [  199.343353] firewire_core 0000:01:00.0: phy config: new root=ffc1, gap_count=5
> > Feb  8 10:11:18  kernel: [  199.346380] firewire_core 0000:01:00.0: phy config: new root=ffc1, gap_count=5
> > Feb  8 10:11:18  kernel: [  199.435397] irq_handler: 28 callbacks suppressed
> > Feb  8 10:11:18  kernel: [  199.435402] firewire_ohci 0000:01:00.0: isochronous cycle too long
> > Feb  8 10:11:18  kernel: [  199.866219] firewire_core 0000:01:00.0: giving up on node ffc0: reading config rom failed: bus reset
> > Feb  8 10:11:18  kernel: [  199.930241] firewire_core 0000:01:00.0: rediscovered device fw0
> > Feb  8 10:11:18  kernel: [  199.930250] firewire_core 0000:01:00.0: giving up on node ffc0: reading config rom failed: bus reset
> > Feb  8 10:11:18  kernel: [  199.930252] firewire_core 0000:01:00.0: giving up on node ffc1: reading config rom failed: bus reset
> > Feb  8 10:11:18  kernel: [  199.930254] firewire_core 0000:01:00.0: phy config: new root=ffc1, gap_count=5
>
> Looks like a problem with the cable or a connector.  Can you check with a different
> cable or device?

I've already tried a different cable and all 3 available ports on the
card. I then plugged it into a Windows machine and all of a sudden I
get sporadic NMIs (memory parity errors) without even connecting a
device. Looks like that card is bad.

Thanks
...Juerg


> Regards,
> Clemens
>
>
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



