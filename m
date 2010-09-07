Message-ID: <4C860A3D.3010701@s5r6.in-berlin.de>
Date: Tue, 07 Sep 2010 11:47:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 update] Be more careful when copying response
	payloads on firewire-core
References: <tkrat.6fdbe4a72b73916a@s5r6.in-berlin.de>
	<tkrat.4bca63397937e6a8@s5r6.in-berlin.de>
In-Reply-To: <tkrat.4bca63397937e6a8@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Update:  removed now superfluous struct member, edited changelog
> 
>  src/fw.c |   10 +++++-----
>  src/fw.h |    1 -
>  2 files changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/src/fw.c b/src/fw.c
> index 54f0a2b..2d3b710 100644
> --- a/src/fw.c
> +++ b/src/fw.c

I missed the following required hunk:

@@ -1239,9 +1239,8 @@ fw_start_phy_packet_write(fw_handle_t handle, quadlet_t
data, unsigned long tag)
                return -1;
        }

-       closure->data   = NULL;
-       closure->length = 0;
-       closure->tag    = tag;
+       closure->data = NULL;
+       closure->tag  = tag;

        send_phy_packet.closure    = ptr_to_u64(closure);
        send_phy_packet.data[0]    =  be32_to_cpu(data);
[...]
> --- a/src/fw.h
> +++ b/src/fw.h
> @@ -69,7 +69,6 @@ struct device {
>  
>  struct request_closure {
>  	void *data;
> -	size_t length;
>  	unsigned long tag;
>  };
>  

Fixed version of the patch will follow in a git pull request.
-- 
Stefan Richter
-=====-==-=- =--= --===
http://arcgraph.de/sr/



