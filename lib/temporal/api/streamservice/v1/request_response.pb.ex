defmodule Temporal.Api.Streamservice.V1.CreateStreamRequest do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.streamservice.v1.CreateStreamRequest",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stream_id, 1, type: :string, json_name: "streamId"

  field :id_conflict_policy, 2,
    type: Temporal.Api.Enums.V1.StreamIdConflictPolicy,
    json_name: "idConflictPolicy",
    enum: true
end

defmodule Temporal.Api.Streamservice.V1.CreateStreamResponse do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.streamservice.v1.CreateStreamResponse",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :created, 1, type: :bool
end

defmodule Temporal.Api.Streamservice.V1.AppendRecordsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.streamservice.v1.AppendRecordsRequest",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stream_id, 1, type: :string, json_name: "streamId"
  field :producer, 2, type: Temporal.Api.Stream.V1.Producer
  field :records, 3, repeated: true, type: Temporal.Api.Stream.V1.AppendRecord
end

defmodule Temporal.Api.Streamservice.V1.AppendRecordsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.streamservice.v1.AppendRecordsResponse",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :first_offset, 1, type: :bytes, json_name: "firstOffset"
  field :last_offset, 2, type: :bytes, json_name: "lastOffset"
end

defmodule Temporal.Api.Streamservice.V1.ReadRecordsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.streamservice.v1.ReadRecordsRequest",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stream_id, 1, type: :string, json_name: "streamId"
  field :after_offset, 2, type: :bytes, json_name: "afterOffset"
  field :max_records, 3, type: :int32, json_name: "maxRecords"
  field :max_bytes, 4, type: :int64, json_name: "maxBytes"
  field :wait, 5, type: Google.Protobuf.Duration
end

defmodule Temporal.Api.Streamservice.V1.ReadRecordsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.streamservice.v1.ReadRecordsResponse",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :records, 1, repeated: true, type: Temporal.Api.Stream.V1.StreamRecord
end

defmodule Temporal.Api.Streamservice.V1.DescribeStreamRequest do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.streamservice.v1.DescribeStreamRequest",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stream_id, 1, type: :string, json_name: "streamId"
end

defmodule Temporal.Api.Streamservice.V1.DescribeStreamResponse do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.streamservice.v1.DescribeStreamResponse",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :last_offset, 1, type: :bytes, json_name: "lastOffset"
end
