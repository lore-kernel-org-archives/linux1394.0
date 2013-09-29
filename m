Date: Sun, 29 Sep 2013 16:37:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 and juju stack
Message-ID: <20130929163715.57284a38@stein>
In-Reply-To: <20130929160357.403b24b5@stein>
References: <20130926153633.GA56496@mactelhm.local>
	<20130929155052.4ff53b24@stein> <20130929160357.403b24b5@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 29 Stefan Richter wrote:
> > http://www.mythtv.org/wiki/Sa3250ch
> http://www.mythtv.org/wiki/6200ch

Same bugs in:
http://www.mythtv.org/wiki/Sa_control.cc
http://www.mythtv.org/wiki/Sa4250_ch_guid

As for http://www.mythtv.org/wiki/Stb-command i.e.
http://code.google.com/p/stb-command/source/browse/trunk/stb-command.c :
This is hardwired to "port" 0 as well.  It requires the physical ID of the
node to be given at the command line (and there is a wrapper script which
apparently uses the plugreport tool of libiec61883 to find a physical ID to
a given GUID).
-- 
Stefan Richter
-=====-===-= =--= ===-=
http://arcgraph.de/sr/



