Message-ID: <4BF6D7D0.70104@s5r6.in-berlin.de>
Date: Fri, 21 May 2010 20:58:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Removal schedule of the ieee1394 kernel drivers
References: <20051229210749.29373.10214.malonedeb@gangotri.ubuntu.com>	<4BF5AC65.8040505@s5r6.in-berlin.de>	<4BF5ACEE.3040900@s5r6.in-berlin.de>
	<201005211930.28668.arnold@arnoldarts.de>
In-Reply-To: <201005211930.28668.arnold@arnoldarts.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnold Krille <arnold@arnoldarts.de>
Cc: linux1394-devel@lists.sourceforge.net

Arnold Krille wrote:
> I would like to verify that using multiple audio-devices at the same time 
> works.

I expect it to.  I did test multiple FCP controllers (that was broken
before 2.6.33-rc3) and iso receivers (that always worked and is heavily
used by industrial video folks); what I did not test yet myself is
multiple iso transmitters.

> And that performance of ffado on juju is not worse then the old stack (with my 
> current 2.6.32-22 its worse).

Regarding CPU usage or regarding reliability?
-- 
Stefan Richter
-=====-==-=- -=-= =-=-=
http://arcgraph.de/sr/



