From: Ben Collins <bcollins@debian.org>
Subject: Re: UPDATE: Per node tlabel's now implemented
Message-ID: <20021018181920.GG540@phunnypharm.org>
References: <20021014125955.GA1493@phunnypharm.org> <20021014231928.GA8873@infernal.debian.net> <3DADBE66.9050106@ict.tuwien.ac.at> <m3iszzvmkf.fsf@DK300KRH.bang-olufsen.dk> <3DB02ABA.4030302@ict.tuwien.ac.at> <20021018155638.GX540@phunnypharm.org> <3DB04E7B.909@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DB04E7B.909@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 11:20:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Fri, Oct 18, 2002 at 08:10:03PM +0200, Manfred Weihs wrote:
> Ben Collins wrote:
> >How about this. a tpool[63], and when each node_entry is created, we do:
> >
> >	ne->tpool = &tpool[nodeid];
> >
> >That seems the best approach to me.
> 
> I have two remarks:
> 1) If you do that, it must be a
>        ne->tpool = &host->tpool[nodeid & 0x3f]

Forgive my psuedo code :)

> >I'm wondering if we should do any tlabel cleanup on bus resets. Anyone?
> 
> I think, we need not do that. IIRC all pending transactions are 
> cancelled on bus resets and during cancelling the tlabels should be 
> freed automatically (I have no time now to check this in the code, but I 
> think, that is the way it works). So there should be no need to 
> explicitly free them, when a bus reset occurs.

Current code has tlabel usage counts in /proc/bus/ieee1394/devices (for
host global and per-node). Give it a check to see if you can cause some
tlabels to go missing.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



