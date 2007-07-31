Message-ID: <46AFAC28.6040000@s5r6.in-berlin.de>
Date: Tue, 31 Jul 2007 23:39:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH 5/6] firewire: fw-sbp2: add support for multiple
	logical units per target
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
	<tkrat.e500fa98795b04c4@s5r6.in-berlin.de>
	<tkrat.82323335e79ef020@s5r6.in-berlin.de>
	<tkrat.4a384a827862d721@s5r6.in-berlin.de>
	<tkrat.da1ec43685b0b9af@s5r6.in-berlin.de>
	<tkrat.2a9a10c4c3df0e58@s5r6.in-berlin.de>
In-Reply-To: <tkrat.2a9a10c4c3df0e58@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

>> This makes multiple logical units on a single target accessible to
>> fw-sbp2.  Successfully tested with the IOI FWB-IDE01AB dual LU bridge.
> 
> Incidentally, the IOI FWB-IDE01AB puts its two LUs into separate unit
> directories:
> 	root directory
> 		unit directory 0
> 			logical unit number entry
> 		unit directory 1
> 			logical unit number entry
> 
> So there are in fact two separate SBP-2 targets presented, each being a
> single-LU target.

Here is an example of a (mostly) successful test with a ROM with two
logical unit number entries within a single unit directory:
https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=242254#c12
It's unknown whether the entries are directly in the unit directory or
further down in logical unit directories, linked from the unit directory.
-- 
Stefan Richter
-=====-=-=== -=== =====
http://arcgraph.de/sr/



