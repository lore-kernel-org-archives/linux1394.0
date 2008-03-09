Message-ID: <47D463B4.4090403@s5r6.in-berlin.de>
Date: Sun, 09 Mar 2008 23:24:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: optic fiber repeaters support status
References: <20080309220225.GA3411@netgate.macqel>
In-Reply-To: <20080309220225.GA3411@netgate.macqel>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Philippe De Muyter wrote:
> I tried once again to use an optic fiber ieee1394b repeater to connect an
> ieee1394a iidc camera to linux using now opensuse 10.3 (2.6.22.17-0.1-bigsmp).
> 
> That does not work :( i.e. linux does not even detect there is a camera
> connected,

If it is S800 GOF, then it should have worked since long ago when S800 
support was added.  If it is S400B...S100B, then it should work since 
Linux 2.6.18.

> and once I got in that situation, even with a direct ieee1394a
> cable the camera is not detected anymore. coriander e.g. is blocked
> endlessly in startup.
> 
> Of course, after a reboot, my iidc camera works flawlessly with a direct
> ieee1394a cable.

I don't understand.  What is the topology of the non-working combination 
of optic hop and 1394a cable hop?

> Do you know if that repeater support problem is fixed in the current
> sources

There haven't been changes which I would consider relevant to optic 
repeaters since 2.6.18.

> or with the alternative stack or if some specific optic fiber
> repeater happen to work ?

The alternative stack has S400B...S100B support since 2.6.23.  Note, it 
still has some fundamental bugs in a number of areas.  Isochronous 
reception is one of it; but there were considerable improvements for 
IIDC submitted for 2.6.25 (-rc1 and later).

> PS : tomorrow I'll be able to provide the kernel messages if someone
> is interested.

Please do so.  Also, do you have any means to check whether the 
repeaters and optic cable aren't defective?  E.g. plug other kinds of 
hardware in.  Even a single Mac would already help to some extent 
because it should at least list the repeaters in the system profiler.

Also, I take it that you properly supply power to both repeaters and to 
the camera...
-- 
Stefan Richter
-=====-==--- --== -=--=
http://arcgraph.de/sr/



