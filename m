From: Ivan Milicin <ivanm@fx.ro>
Reply-To: ivanm@fx.ro
Subject: Re: sbp2 isue in config-rom branch
In-Reply-To: <1074880375.6604.111.camel@stevek.sncorp.intranet.com>
Message-ID: <Pine.LNX.4.44.0401232117090.3103-100000@c-12-118.fx.ro>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 23 11:40:14 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

The results from the test:
1. CSR1212 TEST: bi->crc: 9fbd    calc CRC: 9fbd    msft CRC: 6a03    test calc CRC: bfef
2. CSR1212 TEST: bi->crc: 96a2    calc CRC: a270    msft CRC: 241b    test calc CRC: cf14
3. CSR1212 TEST: bi->crc: 926a    calc CRC: 926a    msft CRC: 95df    test calc CRC: c7d5

I supose the MAXTOR is number 2. (1 and 3 are a P4 and a PPC)

Ivan




