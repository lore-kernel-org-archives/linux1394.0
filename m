Message-ID: <443E0795.9000408@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <443CC4BE.1060600@joow.be> <443D2B0E.8090600@joow.be> <200604121150.15347.dan@dennedy.org>
In-Reply-To: <200604121150.15347.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 13 01:12:02 2006
Content-Type: text/plain; charset=ISO-8859-6; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Daniel Wagner <wagi@monom.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:

> No, you had sent the patch and I have already committed everything in it 
> including what I see in the latest resent patch, but anonymous CVS at SF is 
> horribly out-of-date. Is that the confusion? 

Maybe we should change over to a sf.net subversion repository (for 
freebob)? The documentation says nothing about a sync delay for these 
servers. (whereas the CVS servers should have a sync delay of max 5 
hours... #define hour 600 * minute).

It could be worth the try. I like subversion better anyway.

Pieter



