Date: Wed, 11 Nov 2015 21:59:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20151111215956.6237d09c@kant>
In-Reply-To: <1447272164.2683.6.camel@gmail.com>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<5311F319.5000009@hurleysoftware.com> <563B2314.9090901@mail.de>
	<20151105152732.2477bdbf@kant> <563B6A40.5090005@gmail.com>
	<20151111193236.47221687@kant> <1447272164.2683.6.camel@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 11 Stephan Gatzka wrote:
> Well, again, we are happy and willing to do that. The first thing I would=
 like
> to throw away all the code for "reviving" devices. But there might be a r=
eason
> why these code paths exists,

Do you mean the code around "rediscovered device %s\n"?

Some history:
  - Kristian H=C3=B8gsberg implemented topology analysis very long ago for =
the
    linux1394 stack, but this was never merged into mainline.
  - When Kristian initially submitted juju, detection of new/old/gone
    nodes was based solely on topology analysis.
  - At first the code had a bug.  The topology analysis does not work if
    generation N is compared with generation N+2 or later.  So we added
    the check at the top of detection of new/old/gone nodes which discards
    prior topology data if generations are discontinuous.
  - I added the "reviving" code (which to this day contains mistakes, at
    last the one that is apparently addressed by your patch from March 8
    2014).

Reasons for the "reviving" feature:  Temporarily removing a device from
the software POV (due to a real removal or merely due to a false report of
removal) has dramatically bad impact on some applications.  Classic
example:  Filesystem mounted on an SBP-2 target.  There are several
scenarios where devices go away if we look purely at topology data, i.e.
at selfIDcomplete events, but do not or should not go away from the
application's POV:
  - There are many occasions where topology changes are accompanied by bus
    reset series that cause bus generations from one selfIDcomplete to the
    next to jump rather than to increment.
  - If you have a bus with a TSB41LV06A based hub in the middle, and you
    plug a new node into a TSB41LV06A port, TSB41LV06A often generates two
    selfIDcomplete events in short succession:  One in which nodes behind
    it disappear, and another one where the real topology with all nodes
    behind the TSB41LV06A is reported.
  - Some self-powered devices support repeater functionality when
    self-power is off but bus power is available.  IOW these devices can
    remain in the middle of a daisy chain even when switched off.
    However, the transition from self-power to bus power or vice versa is
    accompanied by a brief period during which the phy is not powered at
    all, causing a selfIDcomplete event in which this node (and therefore
    everything behind it) is no longer present on the bus, followed by
    another selfIDcomplete event in which the node (and everything behind
    it) returns.  Those events are correct yet disruptive.

Conclusion:  You are certainly free to remove the "reviving" /code/, but
you must leave the "reviving" /feature/ intact.  IOW, firewire-core must
hide temporary absence of nodes from upper layers.=20
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D =3D-=3D=3D -=3D-=3D=3D
http://arcgraph.de/sr/



