Subject: Re: Call for patches
References: <20040405201350.24104.qmail@web80508.mail.yahoo.com>
	<20040405210926.GA1466@phunnypharm.org>
	<20040405212059.GC1466@phunnypharm.org>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <20040405212059.GC1466@phunnypharm.org>
Message-ID: <orlll85v44.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  6 20:24:22 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Dmitry Torokhov <dtor_core@ameritech.net>, linux1394-devel@lists.sourceforge.net

On Apr  5, 2004, Ben Collins <bcollins@debian.org> wrote:

>> +			dma_trm_tasklet((unsigned long d));
> Of course this should be (unsigned long)d

FWIW, I've been running -r1203 for over 24 hours without a single
crash.  Still a few aborted operations in /var/log/messages, but those
appear to be harmless.

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



