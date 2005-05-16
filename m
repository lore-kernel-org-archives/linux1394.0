Message-ID: <4288C5D9.5070309@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] libavc1394 endianness bug
References: <4288B198.7050308@esat.kuleuven.ac.be> <200505161712.38150.wagi@monom.org> <200505161715.23194.wagi@monom.org>
In-Reply-To: <200505161715.23194.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 09:09:02 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net, Pieter Palmers <ppalmers@esat.kuleuven.ac.be>, Dan Dennedy <dan@dennedy.org>

That would be due to this code:
            g_fcp_response_length=length/sizeof(quadlet_t);
            /* check if floor'ed*/
            if(g_fcp_response_length*sizeof(quadlet_t)<length) {
                g_fcp_response_length+1;
            }
I did this to support the scenario where the length isn't an integer nb 
of quadlet_t's.
I don't know if this is allowed by the spec, but this was just to be safe.

As I'm thinking about it: it has to be an integer nb of quadlet_t's in 
order to allow byte swapping.

Greets,

Pieter

Daniel Wagner wrote:

>>stream_format test commando. I have tried your patch. As it seems you patch
>>has a off by one problem:
>>  ntohl_block(response, g_fcp_response_length + 1);
>>instead of
>>  ntohl_block(response, g_fcp_response_length);
>>    
>>
>
>of course the other way around...
>
>
>-------------------------------------------------------
>This SF.Net email is sponsored by Oracle Space Sweepstakes
>Want to be the first software developer in space?
>Enter now for the Oracle Space Sweepstakes!
>http://ads.osdn.com/?ad_id=7393&alloc_id=16281&op=click
>_______________________________________________
>Freebob-devel mailing list
>Freebob-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/freebob-devel
>
>  
>




