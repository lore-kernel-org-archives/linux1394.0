Message-ID: <494582B0.4060406@s5r6.in-berlin.de>
Date: Sun, 14 Dec 2008 23:03:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iterating the FFADO iso handlers on Juju
References: <mailman.289918.1228948683.15241.linux1394-devel@lists.sourceforge.net>	<200812102244.mBAMi66h021835@turbo.physics.adelaide.edu.au>
	<27dd34e60812102041l49126817n10408302eaaea816@mail.gmail.com>
	<4945805D.8040803@s5r6.in-berlin.de>
In-Reply-To: <4945805D.8040803@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, ffado-devel@lists.sf.net, Jonathan Woithe <jwoithe@localhost>

> [Adrian Knoth wrote:]
>>>> 08953618222: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
>>>>  discrepancy
>>>> 08953618237: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4810, 68100
>>>> 00, 89900D1, 8AEBA6F, 693A0D1, 3, 4, 3, 105824465
>>>> 08953618255: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8086
> ...
>>>> Could that be due to the low split timeout or is it more likely
>>>> indicating erroneous data in the callback?

It's the latter, or something else.  The split transaction timeout only
has effects on asynchronous traffic, i.e. for controlling the device.
-- 
Stefan Richter
-=====-==--- ==-- -===-
http://arcgraph.de/sr/



