Date: Mon, 21 Mar 2011 14:50:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 31572] New: firewire crash at boot
Message-ID: <20110321145002.5aa8114d@stein>
In-Reply-To: <20110321143203.0fb19bee@stein>
References: <bug-31572-4803@https.bugzilla.kernel.org/>
	<20110321143203.0fb19bee@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

> > https://bugzilla.kernel.org/show_bug.cgi?id=31572
> > Created an attachment (id=51502)
> >  --> (https://bugzilla.kernel.org/attachment.cgi?id=51502)
> > photo of oops

EIP is at vm_map_ram+0xff/0x363.  Clemens, does the hex dump tell you
anything?  (I still can't read those; did not work with assembler after Z80
in the late 1980s.)
-- 
Stefan Richter
-=====-==-== --== =-=-=
http://arcgraph.de/sr/



