From: Matthias Urlichs <smurf@smurf.noris.de>
Subject: Re: Fw: 2.6.7-mm4: regression: ieee1394: sbp2: null pointer dereference
Message-ID: <pan.2004.06.30.03.55.16.732562@smurf.noris.de>
References: <20040629154300.5c938913.akpm@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 29 20:57:00 2004
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> 2.6.7-mm4 oopses when confronted with an unresponsive iee1394 disk.
> 
Correction -- not a regression, also happens with 2.6.7.

Some unrelated timing changes in -mm4 just seem to let it happen a whole
lot more often.

-- 
Matthias Urlichs




