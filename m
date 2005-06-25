From: randy_dunlap <rdunlap@xenotime.net>
Subject: Re: 2.6.12.1 removed EXPORT_SYMBOLs
Message-Id: <20050625105144.3c09b654.rdunlap@xenotime.net>
In-Reply-To: <00ec9080f7063d05ad43a695384e265c@gmail.com>
References: <00ec9080f7063d05ad43a695384e265c@gmail.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 10:54:00 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hani Mustafa <hani.mustafa@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 25 Jun 2005 20:34:42 +0300 Hani Mustafa wrote:

| Hello Folks,
| 
| I was trying to make my sbp2 target implementation work on 2.6.12.1 
| (which was compiling fine on 2.6.11.x), and I noticed some missing 
| functions: hpsb_nodeid_get_entry() and csr1212_new_csr_offset(). Are 
| there alternative functions that I'm missing?

Nope, it's just that the kernel had no (internal) users of these
functions, hence no reason to export them, so they were
unexported 5 months ago:

http://linus.bkbits.net:8080/linux-2.5/diffs/drivers/ieee1394/ieee1394_core.c@1.61?nav=index.html|src/|src/drivers|src/drivers/ieee1394|related/drivers/ieee1394/ieee1394_core.c|cset@1.1982.7.13


---
~Randy



