Subject: Re: UPDATE: Per node tlabel's now implemented
References: <20021014125955.GA1493@phunnypharm.org>
	<20021014231928.GA8873@infernal.debian.net>
	<3DADBE66.9050106@ict.tuwien.ac.at>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <3DADBE66.9050106@ict.tuwien.ac.at>
Message-ID: <m3iszzvmkf.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 07:40:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

Manfred Weihs <weihs@ict.tuwien.ac.at> writes:

[...]

> Another drawback of the node manager apprach is:
> Up to now it is possible to disable the node manager using the
> disable_nodemgr module parameter. I always use this option, because I
> do not need the node manager (it causes unnecessary network traffic in
> my network after bus resets) and it often crashed my machine (ok,
> maybe it became more stable meanwhile; I did not test it for a very
> long time).
> And I think, it is good, that it is optional (maybe it would be
> cleaner to put it into a separate module, than disabling a part of the
> ieee_core module using a module parameter; but that is another issue),
> since many people do not need it.

I think it depends on what your vision of where the linux 1394 stack
should go and what it should do.  If you're using linux for 1394
development, e.g. AV/C or HAVi device prototyping or whatnot, sure,
the nodemgr is in the way, and all you need is direct access to the
bus.  While this type of use shold be possible [1], I think the stack
should (per default) auto-load drivers (hotplug), provide the
node_entry interface used by sbp2, and eventually integrate with the
device model, so that the 1394 stack lines up with the rest of the
subsystems.  And the extra node traffic can be eliminated if you
analyze the self IDs and compare them to previous generations self IDs
(aka incremental bus scan).

Kristian


[1] Which means I agree with your tpool[63] array approach.  We could
also have node entry pointers here so we could do the node ID -> node
entry lookop in constant time, instead of looping through all node
entries every time we send a packet.  On another note, if you want to
be 1394a compliant without the nodemgr, you need some other way to know
the link speed of the device you're talking to... not that we support
this now...




