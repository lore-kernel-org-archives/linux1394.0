Date: Thu, 3 Sep 2026 09:00:57 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] tools/firewire: nosy-dump: fix input file handle leak
Message-ID: <20260903000057.GB2393579@sakamocchi.jp>
References: <20260902023914.959-1-yanlonglong@kylinos.cn>
MIME-Version: 1.0
In-Reply-To: <20260902023914.959-1-yanlonglong@kylinos.cn>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: longlong yan <yanlonglong@kylinos.cn>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hi,

On Wed, Sep 02, 2026 at 10:39:13AM +0800, longlong yan wrote:
> The input file handle opened via the --input option is leaked on
> multiple exit paths:
> 
> 1. When fopen() for the output file fails, the already-opened input
>    handle is not closed before returning.
> 
> 2. When fread() reaches EOF while reading from the input file, the
>    main loop returns directly, bypassing the cleanup section entirely.
> 
> 3. On normal exit (e.g., SIGINT), the cleanup section closes output
>    and fd but never closes input.
> 
> Fix this by closing the input handle on the output-fopen error path
> and in the cleanup section, and by changing the fread EOF early return
> to a break so that the cleanup section runs.
> 
> Signed-off-by: longlong yan <yanlonglong@kylinos.cn>
> ---
>  tools/firewire/nosy-dump.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)

Applied to for-next branch.


Thanks

Takashi Sakamoto



