Message-Id: <200405072150.i47LoT4Z021825@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Tool to send async packets (maybe from file)
In-Reply-To: <1083938573.17511.1.camel@HI260045.de.bosch.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  7 14:51:08 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo.Reinhardt@de.bosch.com
Cc: linux1394-devel@lists.sourceforge.net

On  7 May, Danilo Reinhardt wrote:
> does anybody has a small tool that sends out packets (async) maybe
> readed from a file. I just need traffic on the bus to test something ;)

Try Manfred Weihs' 1394commander (linked from linux1394.org).
It can be drive via an own command line interface but you can
also feed commands through stdin. Though that is probably not
at all efficient for large packets.
-- 
Stefan Richter
-=====-=-=-- -=-= --===
http://arcgraph.de/sr/




