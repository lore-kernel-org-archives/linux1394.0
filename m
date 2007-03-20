Date: Tue, 20 Mar 2007 13:21:43 -0700
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Re: Hardware: Small platform for embedded Linux with 1394
Message-ID: <76C57C8389D4884FD95EC03C@[10.169.6.226]>
In-Reply-To: <45FECE37.9030302@s5r6.in-berlin.de>
References: <FEB7F8A5204AF3DAB2002D10@[10.170.7.6]>
	<45FECE37.9030302@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Monday, March 19, 2007 6:53 PM +0100 Stefan Richter 
<stefanr@s5r6.in-berlin.de> wrote:

> This may be difficult since the 1394b link + phy already take a lot of
> footprint (AFAIK there are no integrated 1394b link/phys available, in
> contrast to 1394a integrated link/phys) and since hardware with UTP
> ports is generally hard to find.

I'm currently using this repeater:

<http://fwdepot.com/thestore/product_info.php/name/FW2UTP5-02B_FireWire_-_UTP5_Repeater_(T-Type)/products_id/681>

It has Texas Instrument's TSB41BA3 and two TSB17BA1's, providing two 
isolated UTP5 connections and one conventional connection.

I've managed to find decent data sheets for these with example schematics 
so I may build my own adapter board to hang on an existing small embedded 
PC.





