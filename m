Message-Id: <200401272039.i0RKdEid012762@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 device management(?) messed up in trunk
In-Reply-To: <20040127000108.GI532@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 27 12:51:55 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 26 Jan, Ben Collins wrote:
> On Tue, Jan 27, 2004 at 12:14:03AM +0100, Stefan Richter wrote:
>> This is kernel 2.6.1 (a mandrake contrib kernel because I'm too
>> lazy to patch the one 3rd party filesystem I like to have by
>> myself) and the ieee1394 trunk 1108:
> 
> This has been fixed for some time. Try 2.6.2-rc2.

Nope, both problems persist with 2.6.2-rc2 + original 1394
drivers (sbp2 Rev 1096) or with the current trunk (sbp2 Rev
1103). That is,

- sbp2 fails to reconnect/ re-login with a 911 based bridge
  (problem seems to be much less pronounced, but not absent,
  with two other bridges, problem was reported by other people
  at linux1394-user as well);

- sbp2 is not noticed about disconnected nodes, a reconnect to
  the removed device is tried instead.

-- 
Stefan Richter
-=====-=-=-- ---= ==-==
http://arcgraph.de/sr/




