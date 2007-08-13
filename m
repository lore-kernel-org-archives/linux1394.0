Message-ID: <46C012B7.2050604@s5r6.in-berlin.de>
Date: Mon, 13 Aug 2007 10:13:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] [198/2many] MAINTAINERS - FIREWIRE SUBSYSTEM
References: <46bff9ed.Ya9JdXR0dvc3Ionf%joe@perches.com>
	<46C011FB.9080109@s5r6.in-berlin.de>
In-Reply-To: <46C011FB.9080109@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: joe@perches.com
Cc: krh@redhat.com, akpm@linux-foundation.org, linux1394-devel@lists.sourceforge.net, torvalds@linux-foundation.org, linux-kernel@vger.kernel.org

On 8/13/2007 10:10 AM, Stefan Richter wrote:
> joe@perches.com wrote:
>> Add file pattern to MAINTAINER entry
>> 
>> Signed-off-by: Joe Perches <joe@perches.com>
>> 
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 9aa822a..18dfe29 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -1895,12 +1895,15 @@ S:	Maintained
>>  F:	fs/*
>>  
>>  FIREWIRE SUBSYSTEM
>> -P:	Kristian Hoegsberg, Stefan Richter
>> -M:	krh@redhat.com, stefanr@s5r6.in-berlin.de
>> +P:	Kristian Hoegsberg
>> +M:	krh@redhat.com
>> +P:	Stefan Richter
>> +M:	stefanr@s5r6.in-berlin.de
>>  L:	linux1394-devel@lists.sourceforge.net
>>  W:	http://www.linux1394.org/
>>  T:	git kernel.org:/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git
>>  S:	Maintained
>> +F:	drivers/ieee/1394/
> 
> Wrong path.
> 
>>  
>>  FIRMWARE LOADER (request_firmware)
>>  L:	linux-kernel@vger.kernel.org
> 
> 
> +F:	drivers/firewire/
> +F:	include/linux/firewire-*.h
> 

PS:  This is of course for FIREWIRE, not for FIRMWARE LOADER.
-- 
Stefan Richter
-=====-=-=== =--- -==-=
http://arcgraph.de/sr/



