From: Andre Eisenbach <andre@eisenbach.com>
Subject: Re: 2.64+ Firewire sbp2 problem - Was: [2.6.7-mm1] Firewire sbp2 problem
References: <200406210125.23577.andre@eisenbach.com> <200406211806.36544.andre@eisenbach.com> <20040622032940.GB29346@phunnypharm.org>
In-Reply-To: <20040622032940.GB29346@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200407080133.08567.andre@eisenbach.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  8 01:34:02 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

At long last - it works :D

After having given up on this, I finally decided to try it with my latest 
kernel again (2.6.7-love7, which is based on 2.6.7-mm6 with unrelated 
patches).

The drive is recognized again and works like a champ!

I didn't really test with anything after 2.6.7-mm1 anymore, but here's the 
list of kernels I tested:

2.6.3 PASS
2.6.4 FAIL
2.6.5 FAIL
2.6.6 FAIL
2.6.7-mm1 FAIL
2.6.7-mm6 PASS

If you guys insist I can test all the mm's inbetween.

Otherwise, let me say thank you very much for all the efforts you put into 
these great open source projects and helping out users like myself!

Regards,
    Andre



