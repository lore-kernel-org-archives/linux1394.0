Subject: Re: [PATCH] fix races in ieee1394_core.c
References: <16535.35963.980340.942613@cargo.ozlabs.ibm.com>
	<20040504124427.GE3647@phunnypharm.org>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <20040504124427.GE3647@phunnypharm.org>
Message-ID: <orlljykab5.fsf@free.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 11 12:57:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Paul Mackerras <paulus@samba.org>, linux1394-devel@lists.sourceforge.net, torvalds@osdl.org, akpm@osdl.org

On May  4, 2004, Ben Collins <bcollins@debian.org> wrote:

>> Comments?  This patch does make firewire work better for me, although
>> still not perfectly (it gets timeouts on the sbp2 login far too often,
>> as well as aborted sbp2 commands from time to time).

> I'll review this patch today.

FWIW, I tried this patch atop of -r1207 in the linux1394 SVN tree, and
the problems I had reported before appear to be gone.  It's a pity
that this didn't make it to 2.6.6 (or did it?  I didn't check); it
would have made 2.6.6 at least as solid as 2.6.3 in terms of ieee1394
support.

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



