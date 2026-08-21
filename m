Date: Sat, 22 Aug 2026 08:41:42 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] tools/firewire: nosy-dump: guard close(fd) when reading
 from input file
Message-ID: <20260821234142.GB243355@sakamocchi.jp>
References: <20260818022034.1895-1-yanlonglong@kylinos.cn>
MIME-Version: 1.0
In-Reply-To: <20260818022034.1895-1-yanlonglong@kylinos.cn>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: longlong yan <yanlonglong@kylinos.cn>
Cc: linux1394-devel@lists.sourceforge.net, takaswie@kernel.org

Hi,

Thanks for the patch, but we are currently in the middle of the merge
window. The patch looks good to me on its own, but the addressed
issue is not so critical, since close(2) for negative (or invalid)
file descriptor just returns -EBADF without a slight side effect
(just setting errno, I guess) and looks to have less disadvantage
in current case.

I'll postpone applying it until closing the merge window.

On Tue, Aug 18, 2026 at 10:20:34AM +0800, longlong yan wrote:
> The file descriptor fd is initialized to -1 and only opened via open()
> when the --input option is not used. However, close(fd) is called
> unconditionally at the end of main(), which results in close(-1) and
> a spurious EBADF error when nosy-dump reads from an input file.
> 
> Guard the close() call with "if (fd >= 0)" to match the existing
> conditional cleanup pattern used for the output file handle.
> 
> Signed-off-by: longlong yan <yanlonglong@kylinos.cn>
> ---
>  tools/firewire/nosy-dump.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/firewire/nosy-dump.c b/tools/firewire/nosy-dump.c
> index 9a906de3a9ef..9cc8626a7e94 100644
> --- a/tools/firewire/nosy-dump.c
> +++ b/tools/firewire/nosy-dump.c
> @@ -1014,7 +1014,8 @@ int main(int argc, const char *argv[])
>  	if (output != NULL)
>  		fclose(output);
>  
> -	close(fd);
> +	if (fd >= 0)
> +		close(fd);
>  
>  	poptFreeContext(con);
>  
> -- 
> 2.43.0

Thanks

Takashi Sakamoto



