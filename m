Date: Thu, 08 Mar 2007 23:43:23 +0100
From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
In-Reply-To: <f5449760703071320n69656cacv3e49b477be218b03@mail.gmail.com>
Message-ID: <20070308224323.129120@gmx.net>
MIME-Version: 1.0
References: <f5449760703071320n69656cacv3e49b477be218b03@mail.gmail.com>
Subject: Re: Packet-per-buffer mode (was Re: raw1394 on juju)
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Kristian,

Von: "Randy Coulman" <rcoulman@gmail.com>

> On 3/7/07, Kristian Høgsberg <krh@redhat.com> wrote:
> >
> > - packet-per-buffer iso receive mode; maybe I'm missing something,
> >    but is this mode useful for anything?
> >
> >
> We use this mode.  We have an application where a number of devices emit
> 1394 packets on a frequent, but somewhat irregular basis.  These packets
> are received on a PC and processed there.  Our system is more
> soft-real-time than hard-real-time, but we only have a certain amount of
> time to get the data from upstream, process it, and send some additional
> data downstream.
> 
> It's been a while, so I don't remember all of the details, but when we
> used buffer-fill mode, we had latency issues during times of low traffic
> because the buffer wouldn't fill fast enough, and by the time our
> application saw the data, it was too late to do what it needed to do. 
> Switching to packet-per-buffer mode solved this problem for us.

We are using it too for our cameras. This was implemented in 2003 so I don't remember the exact details right now which problems we had with the bufferfill mode. We don't generate interrupts on every packet, but maybe all 20 packets. This works good for us. It would be nice if this would keep working.

Greetings
Alex


-- 
"Feel free" - 10 GB Mailbox, 100 FreeSMS/Monat ...
Jetzt GMX TopMail testen: www.gmx.net/de/go/mailfooter/topmail-out



