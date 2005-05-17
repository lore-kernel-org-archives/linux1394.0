Message-ID: <4289BA4C.5000107@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] libavc1394 endianness bug
References: <4288B198.7050308@esat.kuleuven.ac.be>	<200505161712.38150.wagi@monom.org>	<200505161715.23194.wagi@monom.org>	<4288C5D9.5070309@joow.be> <20050517011319.2814a318.billfink@mindspring.com>
In-Reply-To: <20050517011319.2814a318.billfink@mindspring.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 17 02:34:11 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: wagi@monom.org, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net, dan@dennedy.org

Bill Fink wrote:

>On Mon, 16 May 2005, Pieter Palmers wrote:
>
>  
>
>>That would be due to this code:
>>            g_fcp_response_length=length/sizeof(quadlet_t);
>>            /* check if floor'ed*/
>>            if(g_fcp_response_length*sizeof(quadlet_t)<length) {
>>                g_fcp_response_length+1;
>>            }
>>    
>>
>
>I don't know anything about this code, but shouldn't that be:
>
>                g_fcp_response_length+=1;
>
>above?  Or was that just a typo?
>  
>
you are right. it should be

g_fcp_response_length+=1;







