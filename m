Message-ID: <47975C22.3030205@s5r6.in-berlin.de>
Date: Wed, 23 Jan 2008 16:24:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: HP IEEE 1394b FireWire 3-port PCI Card (EA327AA)
References: <20080123085606.GA30538@ingate.macqel>	<20080123104524.GA503@ingate.macqel>
	<47971BC8.5080506@php-site.de>	<20080123113652.GA1494@ingate.macqel>	<47972784.7070305@php-site.de>
	<20080123131119.GA3687@ingate.macqel>
In-Reply-To: <20080123131119.GA3687@ingate.macqel>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: =?ISO-8859-1?Q?Matthias_H=E4nel?= <matthias@php-site.de>, linux1394-devel@lists.sourceforge.net

Philippe De Muyter wrote:
>> >	Minimum System Requirements  	Microsoft® Windows® XP Professiol,
>> >					Windows XP Home.
>> >					Not supported on Linux.

They say "not supported" rather than "does not work".

I agree with Matthias.  There are only TI and LSI 1394b link layer
controllers, they are PCI or PCIe implementations of OHCI-1394, hence
they work with Linux.

We know of one card with 4 TI 1394b LLCs on it which makes trouble under
Linux, but that's probably not because of the LLCs but because of the
custom PCI-X to PCI multiplexing bridge on that card.  (It might expose
otherwise unseen ohci1394 bugs or might be buggy itself.)

Furthermore, there have been some mainboards with TI 1394b LLC which
were found to misbehave under other OSs (strangely low throughput) and
which might therefore misbehave under Linux as well.

But in general, 1394b cards work perfectly under Linux.
-- 
Stefan Richter
-=====-==--- ---= =-===
http://arcgraph.de/sr/



