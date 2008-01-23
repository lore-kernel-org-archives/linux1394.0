Message-ID: <47974FF5.7000205@redhat.com>
Date: Wed, 23 Jan 2008 09:32:21 -0500
From: Jarod Wilson <jwilson@redhat.com>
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
>>>>>
>>>>> 	HP IEEE 1394b FireWire 3-port PCI Card (EA327AA)
>> ...
>>> This site 
>>> (http://h18000.www1.hp.com/products/quickspecs/12528_na/12528_na.HTML)
>>> says it is not, but why ?
>>>
>>> 	...
>>> 	Minimum System Requirements  	Microsoft® Windows® XP Professiol,
>>> 					Windows XP Home.
>>> 					Not supported on Linux.
>>> 	...
>>>
>>> Does someone have real experience ?
>>>
>>>  
>> Well, I don't have real expierences with it but if you have it handy you 
>> could just post the chipset. This
>> is probably the best way to find out if it's running properly.
> 
> I don't have one now, but if do not say NO quickly, I risk having to
> make it work :(.

If its an OHCI compliant chipset, it should Just Work. They (HP) may not
"support" it on Linux, but all the 1394b cards I've seen are OHCI compliant
and work just fine under Linux. I'd really be quite surprised if it didn't work.

I have a suspicion the "not supported on Linux" part may be more directly
translated into "not supported on Red Hat Enterprise Linux", as we didn't
start shipping a firewire driver in RHEL until very recently (5.1 as a tech
preview).

-- 
Jarod Wilson
jwilson@redhat.com




