Subject: Re: sbp2 isue in config-rom branch
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <Pine.LNX.4.44.0401232117090.3103-100000@c-12-118.fx.ro>
References: <Pine.LNX.4.44.0401232117090.3103-100000@c-12-118.fx.ro>
Message-Id: <1074889141.6604.156.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 27 19:02:44 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ivanm@fx.ro
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-01-23 at 11:21, Ivan Milicin wrote:
> The results from the test:
> 1. CSR1212 TEST: bi->crc: 9fbd    calc CRC: 9fbd    msft CRC: 6a03    test calc CRC: bfef
> 2. CSR1212 TEST: bi->crc: 96a2    calc CRC: a270    msft CRC: 241b    test calc CRC: cf14
> 3. CSR1212 TEST: bi->crc: 926a    calc CRC: 926a    msft CRC: 95df    test calc CRC: c7d5
> 
> I supose the MAXTOR is number 2. (1 and 3 are a P4 and a PPC)

That's what I was afraid of.  It's beginning to appear as though there
are some manufacturers that compute the CRC incorrectly and in different
ways (Microsoft has the data byte swapped, and Maxtor, who knows what
they did).  Reverse engineering all the ways that the CRC implementation
can be screwed up is impossible.  I guess I'll be #ifdef'ing the CRC
verification stuff out. 

Thanks for your help.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





