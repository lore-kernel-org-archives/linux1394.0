Message-ID: <44FDF9BC.1000403@s5r6.in-berlin.de>
Date: Wed, 06 Sep 2006 00:27:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.18-rc5-mm1 + all hotfixes -- INFO: possible	recursive	locking
	detected
References: <a44ae5cd0609051037k47d1ad7dsa8276dc0cec416bf@mail.gmail.com>	
	<20060905111306.80398394.akpm@osdl.org>	
	<44FDCEAD.5070905@s5r6.in-berlin.de>
	<1157490479.28193.0.camel@laptopd505.fenrus.org>
In-Reply-To: <1157490479.28193.0.camel@laptopd505.fenrus.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arjan van de Ven <arjan@infradead.org>
Cc: Andrew Morton <akpm@osdl.org>, Herbert Xu <herbert@gondor.apana.org.au>, linux1394-devel@lists.sourceforge.net, Miles Lane <miles.lane@gmail.com>, LKML <linux-kernel@vger.kernel.org>

Arjan van de Ven wrote:
> On Tue, 2006-09-05 at 21:23 +0200, Stefan Richter wrote:
>> This information confuses me. These places are not supposed to be the
>> ones where the locks were actually acquired, are they?
> 
> they should be yes
> (but inlined functions get the name of the function they are inlined
> into)

Was there function inlining performed? E.g. on those functions that are
called from only one place?
-- 
Stefan Richter
-=====-=-==- =--= --==-
http://arcgraph.de/sr/



