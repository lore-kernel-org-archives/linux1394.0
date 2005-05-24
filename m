Message-ID: <4293478A.8060607@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: plug operations
References: <42933CC0.8080705@joow.be> <1116947575.30318.88.camel@kino.dennedy.org>
In-Reply-To: <1116947575.30318.88.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 24 08:28:40 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

Dan Dennedy wrote:

>On Tue, 2005-05-24 at 16:40 +0200, Pieter Palmers wrote:
>  
>
>>Dan,
>>
>>I can't find how to use local plugs with libiec61883. There are 
>>functions to init and create them, but how do we know when another node 
>>manipulates them?
>>    
>>
>
>libraw1394 provides a callback, which is what libiec61883 uses to
>provide responses to transactions on the configured plugs.
>
>  
>
>>I could iterate() on the handle the plugs are created on, but how do I 
>>access the plug contents?
>>    
>>
>
>Using the normal plug access functions in libiec61883, which are
>currently private because I did not yet figure out a nice, endian-safe
>way to expose them.
>  
>
I already thought this was a work in progress.

I'll try and see how I would use/do it and/or what functionallity I need.





